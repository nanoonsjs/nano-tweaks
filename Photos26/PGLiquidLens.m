// PGLiquidLens.m — Photos26
//
// An Objective-C port of LiquidLensView / LiquidGlassView / ZeroCopyBridge from "LiquidGlass" by Alexey Demin
// (the Swift + Metal source nano supplied). The Metal shaders are compiled at runtime from PGLiquidShader.h.
//
// PGLiquidLens is the tab bar's selection lens: a soft resting pill that, when lifted, turns into real refracting
// liquid glass (a Metal view that samples what's behind it), and squashes / stretches with the finger's acceleration.

#import <UIKit/UIKit.h>
#import <Metal/Metal.h>
#import <MetalKit/MetalKit.h>
#import <CoreVideo/CoreVideo.h>
#import <simd/simd.h>
#import "PGLiquidLens.h"
#import "PGLiquidShader.h"
#import "PGOpenGlass.h"

#define PGLG_MAX_RECTS 16

// Mirrors the Metal 'ShaderUniforms' exactly (same alignment rules as Swift's SIMD types)
typedef struct {
    simd_float2 resolution;
    float contentsScale;
    simd_float2 touchPoint;
    float shapeMergeSmoothness;
    float cornerRadius;
    float cornerRoundnessExponent;
    simd_float4 materialTint;
    float glassThickness;
    float refractiveIndex;
    float dispersionStrength;
    float fresnelDistanceRange;
    float fresnelIntensity;
    float fresnelEdgeSharpness;
    float glareDistanceRange;
    float glareAngleConvergence;
    float glareOppositeSideBias;
    float glareIntensity;
    float glareEdgeSharpness;
    float glareDirectionOffset;
    int rectangleCount;
    simd_float4 rectangles[PGLG_MAX_RECTS];
} PGLGUniforms;

// The lens (3.9.4: the fields carry the new shader's parameters, see PGLiquidShader.h)
static PGLGUniforms PGLGLensPreset(void) {
    PGLGUniforms u; memset(&u, 0, sizeof(u));
    u.cornerRoundnessExponent = 2;
    // 3.9.7: one optical model (refraction + Fresnel reflection of the surroundings + a small specular), checked in
    // a CPU port of the shader before shipping. Clean radial bending (no swirl), almost no blur, no gray tint.
    u.materialTint = simd_make_float4(1, 1, 1, 0.025f);
    u.glassThickness = 22;          // bevel width (pt)
    u.refractiveIndex = 1.0f;       // rim refraction, fraction of the bevel
    u.dispersionStrength = 0.10f;   // rim colour spread
    u.fresnelDistanceRange = 1.6f;  // capture 1.6x the lens: the rim refracts / reflects real surroundings
    u.fresnelIntensity = 1.25f;     // centre magnification
    u.fresnelEdgeSharpness = 0.6f;  // rim blur (pt)
    u.glareDistanceRange = 0.0f;    // centre blur (pt): none, the middle stays crisp
    u.glareAngleConvergence = 1.4f;
    u.glareOppositeSideBias = 0.6f;
    u.glareIntensity = 1.0f;
    u.glareEdgeSharpness = 0.10f;   // far-bevel shading
    u.touchPoint = simd_make_float2(-0.55f, 0.83f);
    return u;
}
static const double kLensSizeCoef = 1.6, kLensScaleCoef = 1.0;   // capture 1.3x the lens (the shader bends the rim's share in)

#pragma mark - renderer (shared device + pipeline)

@interface PGLGRenderer : NSObject
@property (nonatomic, strong) id<MTLDevice> device;
@property (nonatomic, strong) id<MTLRenderPipelineState> pipeline;
+ (instancetype)shared;
@end
@implementation PGLGRenderer
+ (instancetype)shared {
    static PGLGRenderer *r; static dispatch_once_t once;
    dispatch_once(&once, ^{
        PGLGRenderer *x = [PGLGRenderer new];
        x.device = MTLCreateSystemDefaultDevice();
        if (x.device) {
            NSError *err = nil;
            id<MTLLibrary> lib = [x.device newLibraryWithSource:kPGLiquidShaderSource options:nil error:&err];
            id<MTLFunction> v = [lib newFunctionWithName:@"fullscreenQuad"], f = [lib newFunctionWithName:@"liquidGlassEffect"];
            if (v && f) {
                MTLRenderPipelineDescriptor *d = [MTLRenderPipelineDescriptor new];
                d.vertexFunction = v; d.fragmentFunction = f;
                d.colorAttachments[0].pixelFormat = MTLPixelFormatBGRA8Unorm;
                x.pipeline = [x.device newRenderPipelineStateWithDescriptor:d error:&err];
            }
            if (!x.pipeline) NSLog(@"[Photos26] liquid glass shaders failed: %@", err);
        }
        r = x;
    });
    return r;
}
@end

#pragma mark - backdrop / shadow helpers

@interface PGLGBackdropView : UIView
@end
@implementation PGLGBackdropView
+ (Class)layerClass { return NSClassFromString(@"CABackdropLayer") ?: [CALayer class]; }
- (instancetype)init {
    if ((self = [super initWithFrame:CGRectZero])) {
        self.userInteractionEnabled = NO;
        @try {
            [self.layer setValue:@NO forKey:@"layerUsesCoreImageFilters"];
            [self.layer setValue:@YES forKey:@"windowServerAware"];
            [self.layer setValue:[NSUUID UUID].UUIDString forKey:@"groupName"];
        } @catch (__unused id e) {}
    }
    return self;
}
@end

@interface PGLGShadowView : UIView
@end
@implementation PGLGShadowView
- (instancetype)init {
    if ((self = [super initWithFrame:CGRectZero])) {
        self.userInteractionEnabled = NO; self.backgroundColor = UIColor.clearColor;
        self.layer.compositingFilter = @"multiplyBlendMode";
    }
    return self;
}
- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat r = 3.5, h = self.bounds.size.height;
    UIBezierPath *p = [UIBezierPath bezierPathWithRoundedRect:CGRectInset(self.bounds, -1, -r / 2) cornerRadius:h / 2];
    [p appendPath:[[UIBezierPath bezierPathWithRoundedRect:CGRectInset(self.bounds, 0, r / 2) cornerRadius:h / 2] bezierPathByReversingPath]];
    self.layer.shadowPath = p.CGPath; self.layer.shadowRadius = r; self.layer.shadowOpacity = 0.2;
    self.layer.shadowOffset = CGSizeMake(0, r + 2);
}
@end

#pragma mark - the glass (MTKView)

@interface PGLGView : MTKView <MTKViewDelegate>
@property (nonatomic, weak) UIView *captureRoot;   // when set: render this view's layers (reliable on iOS 16)
@property (nonatomic, weak) UIView *hideWhileCapturing;
@property (nonatomic, copy) void (^capturing)(BOOL on);
@property (nonatomic, copy) void (^drawUnder)(CGContextRef ctx);
@end
@implementation PGLGView {
    PGLGUniforms _base;
    id<MTLCommandQueue> _queue;
    id<MTLBuffer> _uniforms;
    CVMetalTextureCacheRef _cache;
    CVPixelBufferRef _pixels;
    CVMetalTextureRef _cvTexture;
    id<MTLTexture> _background;
    PGLGBackdropView *_backdrop;
    PGLGShadowView *_shadow;
}
- (instancetype)initLens {
    PGLGRenderer *r = [PGLGRenderer shared];
    if (!r.pipeline) return nil;
    if ((self = [super initWithFrame:CGRectZero device:r.device])) {
        _base = PGLGLensPreset();
        _queue = [r.device newCommandQueue];
        self.preferredFramesPerSecond = 120;
        _uniforms = [r.device newBufferWithLength:sizeof(PGLGUniforms) options:0];
        CVMetalTextureCacheCreate(kCFAllocatorDefault, NULL, r.device, NULL, &_cache);
        _backdrop = [PGLGBackdropView new];
        _shadow = [PGLGShadowView new]; [self addSubview:_shadow];
        self.colorPixelFormat = MTLPixelFormatBGRA8Unorm;
        self.opaque = NO; self.layer.opaque = NO; self.backgroundColor = UIColor.clearColor;
        self.userInteractionEnabled = NO;
        self.delegate = self;
        self.paused = YES; self.enableSetNeedsDisplay = NO;
    }
    return self;
}
- (void)dealloc {
    if (_cvTexture) CFRelease(_cvTexture);
    if (_pixels) CVPixelBufferRelease(_pixels);
    if (_cache) CFRelease(_cache);
    [_backdrop removeFromSuperview];
}
- (void)setRunning:(BOOL)on {
    self.paused = !on;
    if (!on) [_backdrop removeFromSuperview];
}
- (void)setupBufferW:(size_t)w h:(size_t)h {
    if (w < 1 || h < 1) return;
    // 3.8.5: keep the buffer while the size is close (the stretch changes it every frame); capture scales to fit it
    if (_pixels) {
        double cw = CVPixelBufferGetWidth(_pixels), ch = CVPixelBufferGetHeight(_pixels);
        if (fabs(cw - w) / cw < 0.15 && fabs(ch - h) / ch < 0.15) return;
    }
    if (_cvTexture) { CFRelease(_cvTexture); _cvTexture = NULL; }
    if (_pixels) { CVPixelBufferRelease(_pixels); _pixels = NULL; }
    NSDictionary *attrs = @{ (id)kCVPixelBufferMetalCompatibilityKey: @YES, (id)kCVPixelBufferCGImageCompatibilityKey: @YES, (id)kCVPixelBufferIOSurfacePropertiesKey: @{} };
    if (CVPixelBufferCreate(kCFAllocatorDefault, w, h, kCVPixelFormatType_32BGRA, (__bridge CFDictionaryRef)attrs, &_pixels) != kCVReturnSuccess) return;
    CVMetalTextureCacheCreateTextureFromImage(kCFAllocatorDefault, _cache, _pixels, NULL, MTLPixelFormatBGRA8Unorm, w, h, 0, &_cvTexture);
}
- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat s = self.layer.contentsScale * kLensSizeCoef * kLensScaleCoef;
    [self setupBufferW:(size_t)(self.bounds.size.width * s) h:(size_t)(self.bounds.size.height * s)];
    _shadow.frame = self.bounds;
}
// what's behind, rendered from a root view's layers (the lens itself hidden meanwhile)
- (void)captureRoot:(UIView *)root {
    if (!_pixels || !_cvTexture) return;
    CALayer *cur = self.layer.presentationLayer ?: self.layer;
    CGRect f = [cur convertRect:cur.bounds toLayer:root.layer];
    CGSize cs = CGSizeMake(f.size.width * kLensSizeCoef, f.size.height * kLensSizeCoef);
    CGRect cap = CGRectMake(CGRectGetMidX(f) - cs.width / 2, CGRectGetMidY(f) - cs.height / 2, cs.width, cs.height);
    CGFloat scale = self.layer.contentsScale * kLensScaleCoef;
    CVPixelBufferLockBaseAddress(_pixels, 0);
    size_t w = CVPixelBufferGetWidth(_pixels), h = CVPixelBufferGetHeight(_pixels), bpr = CVPixelBufferGetBytesPerRow(_pixels);
    CGColorSpaceRef csp = CGColorSpaceCreateDeviceRGB();
    CGContextRef ctx = CGBitmapContextCreate(CVPixelBufferGetBaseAddress(_pixels), w, h, 8, bpr, csp, kCGImageAlphaPremultipliedFirst | kCGBitmapByteOrder32Little);
    CGColorSpaceRelease(csp);
    if (ctx) {
        // 3.8.5: clear: the lens is see-through (the real bar shows under it); the capture is only what it refracts
        CGContextClearRect(ctx, CGRectMake(0, 0, w, h));
        // no flip: the shader's uv runs bottom-up, so the unflipped (upside-down in memory) render is what it wants.
        // scale so the captured rect fills the buffer exactly, whatever size it was made for (no offset copy)
        (void)scale;
        CGContextScaleCTM(ctx, w / MAX(1, cs.width), h / MAX(1, cs.height));
        CGContextTranslateCTM(ctx, -cap.origin.x, -cap.origin.y);
        if (self.drawUnder) self.drawUnder(ctx);
        UIView *hide = self.hideWhileCapturing ?: self;
        BOOL was = hide.layer.hidden; hide.layer.hidden = YES;
        void (^cap)(BOOL) = self.capturing;
        // 3.8.6: always put everything back, even if rendering throws (it left the tab blank)
        @try { if (cap) cap(YES); [root.layer renderInContext:ctx]; }
        @catch (__unused id e) {}
        @finally { if (cap) cap(NO); hide.layer.hidden = was; }
        CGContextRelease(ctx);
    }
    CVPixelBufferUnlockBaseAddress(_pixels, 0);
    CVMetalTextureCacheFlush(_cache, 0);
    _background = CVMetalTextureGetTexture(_cvTexture);
}
// what's behind: a backdrop layer under us, drawn into the shared pixel buffer (zero copy into the texture)
- (void)capture {
    UIView *root = self.captureRoot;
    if (root) { [self captureRoot:root]; return; }
    UIView *sv = self.superview;
    if (!sv || !_pixels || !_cvTexture) return;
    CALayer *cur = self.layer.presentationLayer ?: self.layer;
    CGRect f = [cur convertRect:cur.bounds toLayer:sv.layer];
    CGSize cs = CGSizeMake(f.size.width * kLensSizeCoef, f.size.height * kLensSizeCoef);
    _backdrop.frame = CGRectMake(CGRectGetMidX(f) - cs.width / 2, CGRectGetMidY(f) - cs.height / 2, cs.width, cs.height);
    if (_backdrop.superview != sv) [sv insertSubview:_backdrop belowSubview:self];
    CGFloat scale = self.layer.contentsScale * kLensScaleCoef;
    CVPixelBufferLockBaseAddress(_pixels, 0);
    void *data = CVPixelBufferGetBaseAddress(_pixels);
    size_t w = CVPixelBufferGetWidth(_pixels), h = CVPixelBufferGetHeight(_pixels), bpr = CVPixelBufferGetBytesPerRow(_pixels);
    CGColorSpaceRef cs2 = CGColorSpaceCreateDeviceRGB();
    CGContextRef ctx = CGBitmapContextCreate(data, w, h, 8, bpr, cs2, kCGImageAlphaPremultipliedFirst | kCGBitmapByteOrder32Little);
    CGColorSpaceRelease(cs2);
    if (ctx) {
        CGContextClearRect(ctx, CGRectMake(0, 0, w, h));
        CGContextScaleCTM(ctx, scale, scale);
        UIGraphicsPushContext(ctx);
        [_backdrop drawViewHierarchyInRect:_backdrop.bounds afterScreenUpdates:NO];
        UIGraphicsPopContext();
        CGContextRelease(ctx);
    }
    CVPixelBufferUnlockBaseAddress(_pixels, 0);
    CVMetalTextureCacheFlush(_cache, 0);
    _background = CVMetalTextureGetTexture(_cvTexture);
}
- (void)updateUniforms {
    PGLGUniforms u = _base;
    CGFloat sc = self.layer.contentsScale;
    u.resolution = simd_make_float2(self.bounds.size.width * sc, self.bounds.size.height * sc);
    u.contentsScale = sc;
    u.shapeMergeSmoothness = 0.2f;
    u.rectangleCount = 1;
    u.rectangles[0] = simd_make_float4(0, 0, self.bounds.size.width, self.bounds.size.height);
    u.cornerRadius = self.layer.cornerRadius;
    // the light sits up and to the left of the screen: it swings round the rim as the lens slides
    UIWindow *w = self.window;
    if (w) {
        CALayer *cur = self.layer.presentationLayer ?: self.layer;
        CGPoint c = [cur convertPoint:CGPointMake(CGRectGetMidX(cur.bounds), CGRectGetMidY(cur.bounds)) toLayer:w.layer];
        double fx = c.x / MAX(1.0, w.bounds.size.width) - 0.5;
        double a = M_PI * (0.64 + fx * 0.35);
        u.touchPoint = simd_make_float2((float)cos(a), (float)sin(a));
    }
    memcpy(_uniforms.contents, &u, sizeof(u));
}
- (void)mtkView:(MTKView *)view drawableSizeWillChange:(CGSize)size {}
- (void)drawInMTKView:(MTKView *)view {
    [self updateUniforms];
    @try { [self capture]; } @catch (__unused id e) {}
    id<CAMetalDrawable> drawable = self.currentDrawable;
    MTLRenderPassDescriptor *rp = self.currentRenderPassDescriptor;
    if (!drawable || !rp) return;
    rp.colorAttachments[0].clearColor = MTLClearColorMake(0, 0, 0, 0);
    rp.colorAttachments[0].loadAction = MTLLoadActionClear;
    id<MTLCommandBuffer> cb = [_queue commandBuffer];
    id<MTLRenderCommandEncoder> enc = [cb renderCommandEncoderWithDescriptor:rp];
    [enc setRenderPipelineState:[PGLGRenderer shared].pipeline];
    [enc setFragmentBuffer:_uniforms offset:0 atIndex:0];
    if (_background) [enc setFragmentTexture:_background atIndex:0];
    [enc drawPrimitives:MTLPrimitiveTypeTriangleStrip vertexStart:0 vertexCount:4];
    [enc endEncoding];
    [cb presentDrawable:drawable];
    [cb commit];
}
@end

#pragma mark - the lens

@implementation PGLiquidLens {
    UIView *_resting;
    UIView *_glass;   // 4.0: OpenGlass (PGOpenGlassView) when it runs, else the older shader (PGLGView)
    CADisplayLink *_link;
    NSMutableArray<NSValue *> *_pos;   // (x, y) samples
    NSMutableArray<NSNumber *> *_times;
    CFTimeInterval _lastT;
    double _vel;
}
+ (BOOL)available { return [PGLGRenderer shared].pipeline != nil; }
- (instancetype)initWithFrame:(CGRect)frame {
    if ((self = [super initWithFrame:frame])) {
        self.clipsToBounds = NO; self.userInteractionEnabled = NO;
        _resting = [UIView new]; _resting.userInteractionEnabled = NO;
        _resting.backgroundColor = [UIColor colorWithWhite:1 alpha:0.3];
        _resting.layer.cornerCurve = kCACornerCurveContinuous;
        [self addSubview:_resting];
        // 4.0: OpenGlass (mi11ion, MIT): Apple-tuned glass that captures the real layers under it
        if ([PGOpenGlassView available]) {
            PGOpenGlassView *og = [[PGOpenGlassView alloc] initWithFrame:CGRectZero];
            OGGlassConfig c = OGGlassConfigDefault();
            // the tab bar's lens: clear (OpenGlass's .clear style), a little magnification, colour on the rim
            c.blurRadius = 1.2f;
            c.refractionStrength = 1.0f;
            c.edgeBandMultiplier = 0.22f;
            c.chromeStrength = 5.0f;
            c.zoom = 1.18f;
            c.glassTintStrength = 0.10f;
            c.edgeShadowStrength = 0.01f;
            c.overallShadowStrength = 0.02f;
            og.config = c;
            _glass = og;
        } else {
            _glass = [[PGLGView alloc] initLens];
        }
        _glass.alpha = 0;
        _pos = [NSMutableArray array]; _times = [NSMutableArray array];
    }
    return self;
}
- (PGLGView *)lg { return [_glass isKindOfClass:[PGLGView class]] ? (PGLGView *)_glass : nil; }
- (BOOL)usesOpenGlass { return [_glass isKindOfClass:[PGOpenGlassView class]]; }
- (void)setDrawUnder:(void (^)(CGContextRef))cb { _drawUnder = [cb copy]; self.lg.drawUnder = cb; }
- (void)setCapturing:(void (^)(BOOL))cb { _capturing = [cb copy]; self.lg.capturing = cb; }
- (void)setCaptureRoot:(UIView *)root { _captureRoot = root; self.lg.captureRoot = root; self.lg.hideWhileCapturing = self; }
- (UIColor *)restingColor { return _resting.backgroundColor; }
- (void)setRestingColor:(UIColor *)c { _resting.backgroundColor = c; }
- (void)layoutSubviews {
    [super layoutSubviews];
    _resting.frame = self.bounds;
    _resting.layer.cornerRadius = MIN(self.bounds.size.width, self.bounds.size.height) / 2;
    if (!_lifted) { _glass.frame = self.bounds; }
    _glass.layer.cornerRadius = _resting.layer.cornerRadius;
}
- (void)setLifted:(BOOL)lifted animated:(BOOL)animated alongside:(void (^)(void))along {
    if (lifted == _lifted) return;
    _lifted = lifted;
    if (lifted) {
        if (_glass) {
            _glass.frame = self.bounds; _glass.layer.cornerRadius = _resting.layer.cornerRadius; _glass.alpha = 0;
            _glass.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
            [self addSubview:_glass]; [self.lg setRunning:YES];
        }
        [_pos removeAllObjects]; [_times removeAllObjects];
        [_link invalidate]; _link = [CADisplayLink displayLinkWithTarget:self selector:@selector(track)];
        _lastT = 0; _vel = 0;
        if (@available(iOS 15.0, *)) _link.preferredFrameRateRange = CAFrameRateRangeMake(80, 120, 120);
        [_link addToRunLoop:NSRunLoop.mainRunLoop forMode:NSRunLoopCommonModes];
        void (^a)(void) = ^{ self->_resting.alpha = self->_glass ? 0 : 1; self->_glass.alpha = 1; if (along) along(); };   // 3.9.4: the glass carries its own body
        if (animated) [UIView animateWithDuration:0.4 delay:0 usingSpringWithDamping:0.7 initialSpringVelocity:0 options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction animations:a completion:nil];
        else a();
    } else {
        [_link invalidate]; _link = nil;
        [_pos removeAllObjects]; [_times removeAllObjects];
        _glass.frame = self.bounds;
        // 3.8.2: the glass shrinks with the lens (no oversized stale copy below it) and fades faster
        void (^a)(void) = ^{ if (along) along(); self->_glass.frame = self.bounds; self->_resting.alpha = 1; };
        // 3.8.4: the glass fades before the lens shrinks under it (no double icon), and is always removed after
        if (animated) [UIView animateWithDuration:0.14 delay:0 options:UIViewAnimationOptionBeginFromCurrentState animations:^{ self->_glass.alpha = 0; } completion:nil];
        else _glass.alpha = 0;
        UIView *gl = _glass;
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.6 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            if (self->_lifted) return;
            [gl.layer removeAllAnimations]; gl.alpha = 0; if ([gl isKindOfClass:[PGLGView class]]) [(PGLGView *)gl setRunning:NO]; [gl removeFromSuperview];
            self->_resting.alpha = 1;
        });
        void (^done)(BOOL) = ^(BOOL fin) { if (!fin || self->_lifted) return; [self.lg setRunning:NO]; [self->_glass removeFromSuperview]; };
        if (animated) [UIView animateWithDuration:0.5 delay:0 usingSpringWithDamping:0.8 initialSpringVelocity:0 options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction animations:a completion:done];
        else { a(); done(YES); }
    }
}
// 3.8.3: every frame the lens glides toward the finger (critically damped, frame-rate independent) instead of a
// new UIView spring per touch event, and stretches with its smoothed speed (not noisy acceleration)
- (void)track {
    CFTimeInterval now = CACurrentMediaTime();
    double dt = _lastT > 0 ? MIN(now - _lastT, 1.0 / 30) : 1.0 / 120; _lastT = now;
    CGRect f = self.frame, t = self.targetFrame;
    if (self.following && !CGRectIsEmpty(t)) {
        double k = 1 - exp(-dt * 22);
        CGRect n = CGRectMake(f.origin.x + (t.origin.x - f.origin.x) * k, f.origin.y + (t.origin.y - f.origin.y) * k,
                              f.size.width + (t.size.width - f.size.width) * k, f.size.height + (t.size.height - f.size.height) * k);
        double vx = (CGRectGetMidX(n) - CGRectGetMidX(f)) / dt;
        _vel += (vx - _vel) * (1 - exp(-dt * 12));
        [UIView performWithoutAnimation:^{ self.frame = n; }];
        f = n;
    } else _vel *= exp(-dt * 12);
    CGFloat s = MIN(0.14, fabs(_vel) * 0.00022);
    CGSize b = f.size;
    CGFloat w = b.width * (1 + s), h = b.height * (1 - s * 0.6);
    [UIView performWithoutAnimation:^{ self->_glass.frame = CGRectMake((b.width - w) / 2, (b.height - h) / 2, w, h); }];
    if (self.moved) self.moved(f);
}
- (void)dealloc { [_link invalidate]; }
@end
