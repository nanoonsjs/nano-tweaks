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

// The ".lens" preset
static PGLGUniforms PGLGLensPreset(void) {
    PGLGUniforms u; memset(&u, 0, sizeof(u));
    u.cornerRoundnessExponent = 2;
    // 3.8.2: tuned against iOS 26's tab bar lens: a wider bending band at the edge (content warps and splits into
    // colour there) and a clear, slightly magnified middle
    // 3.8.7: matched to the iOS 26 Music tab bar: a thick rim that wraps the content round the edge with colour
    // fringes, nearly no magnification in the middle
    // 4.2: the numbers are UiUi's own (control lens recipe), computed in the shader from the lens's size;
    // materialTint = the bar's tone (rgb) and how dark it is beyond the bar (a), set per frame
    u.materialTint = simd_make_float4(0.16f, 0.16f, 0.16f, 0.35f);
    return u;
}
static const double kLensSizeCoef = 1.0, kLensScaleCoef = 1.0;   // 3.8.2: shows 86% of what is under it = ~1.16x magnified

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
            // 4.1: the compile result where it can be read over SSH (Photos' tmp folder)
            @try {
                NSString *msg = lib ? (err ? [@"ok with warnings\n" stringByAppendingString:err.localizedDescription] : @"ok") : (err.localizedDescription ?: @"failed");
                [msg writeToFile:[NSTemporaryDirectory() stringByAppendingPathComponent:@"pg_shader.txt"] atomically:YES encoding:NSUTF8StringEncoding error:nil];
            } @catch (__unused id e) {}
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
@property (nonatomic, copy) NSArray<UIView *> *captureOnly;   // 4.7.5: draw just these (children of the root)
@property (nonatomic, copy) void (^drawUnder)(CGContextRef ctx);
@property (nonatomic, copy) NSArray<NSValue *> *itemRects;   // 4.1: the tabs, in the lens's superview
@property (nonatomic) CGRect barRect;                         // 4.2: the bar, in the lens's superview
@property (nonatomic, strong) UIColor *barColor;
@property (nonatomic) double lift;   // 4.4: UiUi's lift progress (the glass's effects grow with it)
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
        _shadow = nil;   // 4.5.3: its ring-shaped shadow, offset 5.5 pt down, read as a second lens (UiUi's inner shadow is in the shader)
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
        // 4.7.5: only the lens's own copies are drawn, one by one: hiding everything else around each capture
        // (60 times a second) made Liquid Glass's live glass on the bar drop to flat gray while the lens was up
        NSArray<UIView *> *only = self.captureOnly;
        if (only.count) {
            for (UIView *v in only) {
                if (v.superview != root) continue;
                CALayer *l = v.layer; if (l.opacity < 0.01) continue;
                BOOL wh = l.hidden; l.hidden = NO;
                CGContextSaveGState(ctx);
                CGContextSetAlpha(ctx, l.opacity);
                CGContextTranslateCTM(ctx, l.position.x, l.position.y);
                CGContextConcatCTM(ctx, CATransform3DGetAffineTransform(l.transform));
                CGContextTranslateCTM(ctx, -l.bounds.size.width * l.anchorPoint.x - l.bounds.origin.x, -l.bounds.size.height * l.anchorPoint.y - l.bounds.origin.y);
                @try { [l renderInContext:ctx]; } @catch (__unused id e) {}
                CGContextRestoreGState(ctx);
                l.hidden = wh;
            }
            CGContextRelease(ctx);
            CVPixelBufferUnlockBaseAddress(_pixels, 0);
            CVMetalTextureCacheFlush(_cache, 0);
            _background = CVMetalTextureGetTexture(_cvTexture);
            return;
        }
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
    // 4.1: the tabs under the lens (centre and half size in lens space, y up) so they can grow about their middles
    UIView *host = self.superview.superview;
    CGFloat bw = self.bounds.size.width, bh = self.bounds.size.height;
    // 4.2: the bar (rectangles[5]) and its tone, for the page under the lens
    if (host && !CGRectIsEmpty(self.barRect)) {
        CGRect r = [self convertRect:self.barRect fromView:host];
        u.rectangles[5] = simd_make_float4((float)(CGRectGetMidX(r) - bw / 2), (float)(bh / 2 - CGRectGetMidY(r)), (float)(r.size.width / 2), (float)(r.size.height / 2));
    }
    if (self.barColor) {
        CGFloat r = 0, g = 0, b = 0, a = 1;
        if ([[self.barColor resolvedColorWithTraitCollection:self.traitCollection] getRed:&r green:&g blue:&b alpha:&a])
            u.materialTint = simd_make_float4((float)r, (float)g, (float)b, u.materialTint.w);
    }
    for (NSValue *v in self.itemRects) {
        if (u.rectangleCount >= 4 || !host) break;
        CGRect r = [self convertRect:v.CGRectValue fromView:host];
        u.rectangles[u.rectangleCount++] = simd_make_float4((float)(CGRectGetMidX(r) - bw / 2), (float)(bh / 2 - CGRectGetMidY(r)), (float)(r.size.width / 2), (float)(r.size.height / 2));
    }
    u.cornerRadius = self.layer.cornerRadius;
    u.glassThickness = (float)self.lift;   // 4.4: the lift, for the shader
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

// =============================================================================
// Photos26 4.4: the lens's motion, ported from ktiays' UiUi (MIT, (c) 2026 ktiays; see THIRD_PARTY_NOTICES):
//   Spring / SpringState      (Animation/Spring.h, SpringState.h): the closed-form damped spring, retargeting
//   VelocityIntegrator        (Animation/VelocityIntegrator): smoothed velocity and directionless acceleration
//   FlexInteraction            (Interactions/FlexInteraction): the LiquidLens variant's squash / stretch springs
//   LiquidLensView (Large)    (Views/LiquidLens): expansion and lift springs, the 0.22 s minimum hang time
//   TabBar                     (Views/TabBar): the selection position spring and the release once near the tab
// =============================================================================

typedef struct { double w, d; } PGSpring;   // angular frequency, decay constant (mass 1)
static PGSpring PGSpringMake(double response, double damping) {
    const double tau = 2 * M_PI, factor = damping > 1 ? -tau : tau;
    return (PGSpring){ factor * sqrt(fabs(1 - damping * damping)) / response, tau * damping / response };
}
static double PGSpringStiffness(PGSpring s) { return s.w * fabs(s.w) + s.d * s.d; }
// Spring::value / Spring::velocity: from 0 toward `delta` with initial velocity v0, after t seconds
static void PGSpringEval(PGSpring s, double delta, double v0, double t, double *dx, double *v) {
    const double w = s.w, d = s.d;
    if (w > 0) {
        double e = exp(-d * t), sn = sin(w * t), cs = cos(w * t);
        *dx = delta - ((delta * d - v0) * sn / w + delta * cs) * e;
        *v = (delta * d - v0) * ((d * sn - w * cs) * e / w) + delta * (w * sn + d * cs) * e;
    } else if (w < 0) {
        double slow = -w - d, fast = w - d, e1 = exp(slow * t), e2 = exp(fast * t);
        *dx = delta * (((d - w) * e1 + slow * e2) / (w * 2) + 1) - v0 * (e1 - e2) / (w * 2);
        double t1 = slow * e1, t2 = fast * e2;
        *v = delta * (((d - w) * t1 + slow * t2) / (w * 2)) - v0 * (t1 - t2) / (w * 2);
    } else {
        double e = exp(-d * t);
        *dx = delta - (delta + (delta * d - v0) * t) * e;
        *v = (delta * d - v0) * (d * t - 1) * e + delta * d * e;
    }
}
typedef struct { double x, v, target; PGSpring s; BOOL running; } PGSpringState;
static PGSpringState PGSS(double x, PGSpring s) { return (PGSpringState){ x, 0, x, s, NO }; }
static void PGSSSnap(PGSpringState *st, double x) { st->x = st->target = x; st->v = 0; st->running = NO; }
static void PGSSRetarget(PGSpringState *st, double next, PGSpring s, double impulse) {
    if (impulse > 0) st->v += (next - st->target) * impulse * PGSpringStiffness(s);
    st->target = next; st->s = s;
    st->running = (st->target != st->x) || st->v != 0;
}
// returns YES while it keeps moving
static BOOL PGSSAdvance(PGSpringState *st, double dt, double tolPos, double tolVel) {
    BOOL settled = fabs(st->target - st->x) <= tolPos && fabs(st->v) <= tolVel;
    if (!st->running && settled) { st->x = st->target; st->v = 0; return NO; }
    if (dt > 0) { double dx, v; PGSpringEval(st->s, st->target - st->x, st->v, dt, &dx, &v); st->x += dx; st->v = v; }
    if (fabs(st->target - st->x) <= tolPos && fabs(st->v) <= tolVel) { st->x = st->target; st->v = 0; st->running = NO; return NO; }
    return YES;
}

// VelocityIntegrator with FlexInteraction's movement configuration {5 samples, 0.05 s, smoothing 0.3 / 0.3 / 0.3,
// directionless acceleration, differentiated from the previous sample}
typedef struct { double t; CGPoint p, v, a; } PGVSample;
typedef struct {
    PGVSample s[5]; int n;
    BOOL hasP, hasV, hasA; CGPoint fp, fv, fa;
} PGVelocity;
static CGPoint PGFilter(CGPoint in, BOOL *has, CGPoint *prev, double w) {
    if (*has) in = CGPointMake(w * in.x + (1 - w) * prev->x, w * in.y + (1 - w) * prev->y);
    *has = YES; *prev = in; return in;
}
static void PGVReset(PGVelocity *g) { g->n = 0; g->hasP = g->hasV = g->hasA = NO; }
static PGVSample PGVSampleAt(PGVelocity *g, CGPoint pt, double t) {
    PGVSample prev = g->n ? g->s[g->n - 1] : (PGVSample){0};
    if (g->n) {
        double dt = t - g->s[g->n - 1].t;
        if (dt < .0001) return prev;
        if (dt > 0.05) PGVReset(g);
    }
    PGVSample e = { t, PGFilter(pt, &g->hasP, &g->fp, 0.3), CGPointZero, CGPointZero };
    if (g->n) {
        PGVSample last = g->s[g->n - 1]; double dt = t - last.t;
        e.v = PGFilter(CGPointMake((e.p.x - last.p.x) / dt, (e.p.y - last.p.y) / dt), &g->hasV, &g->fv, 0.3);
        e.a = PGFilter(CGPointMake((fabs(e.v.x) - fabs(last.v.x)) / dt, (fabs(e.v.y) - fabs(last.v.y)) / dt), &g->hasA, &g->fa, 0.3);
    }
    while (g->n && (t - g->s[0].t > 0.05 || g->n >= 5)) { memmove(&g->s[0], &g->s[1], sizeof(PGVSample) * (g->n - 1)); g->n--; }
    g->s[g->n++] = e;
    return e;
}

static double PGSoftLimit(double v, double lo, double hi) {
    if (hi <= lo) return lo;
    double tail = (hi - lo) / 3;
    if (v < lo) return lo + tail * tanh(.55 * (v - lo) / tail);
    if (v > hi) return hi + tail * tanh(.55 * (v - hi) / tail);
    return v;
}
static double PGLerp(double a, double b, double t) { return a + (b - a) * t; }
// FlexInteraction's specification for the LiquidLens variant
typedef struct { double normalization, movement, minimum, maximum, response, damping, trackingResponse, trackingDamping; } PGFlexSpec;
static PGFlexSpec PGFlexSpecFor(CGSize size) {
    double t = MAX(0, MIN(1, (MIN(size.width, size.height) - 37) / 33));
    PGFlexSpec s;
    s.normalization = PGLerp(2000, 2500, t);
    s.movement = PGLerp(10, 100, t);
    s.minimum = PGLerp(0.9, 0.75, t);
    s.maximum = PGLerp(1.1, 1.15, t);
    s.response = s.trackingResponse = PGLerp(0.444, 0.5, t);
    s.damping = PGLerp(0.56, 1, t);
    s.trackingDamping = PGLerp(0.56, 0.9, t);
    return s;
}

#pragma mark - the lens

@implementation PGLiquidLens {
    UIView *_resting;
    PGLGView *_glass;
    CADisplayLink *_link;
    CFTimeInterval _lastT;
    BOOL _liftedState;        // LiquidLensView's lifted_
    BOOL _releasePending;     // TabBar's releaseLensWhenNearTarget_
    BOOL _dragged;            // the finger has moved since the lift (TabBar: GestureState::Changed)
    double _liftTime, _unliftDeadline, _landTime, _lowerTime;
    CGSize _restSize, _liftSize;
    PGSpringState _x, _y, _expansion, _lift;
    PGSpringState _flex[4];   // scale x, scale y, translation x, translation y
    BOOL _flexActive;
    PGVelocity _vel;
    double _sampleT;
    PGVSample _lastMove;
    CGRect _drawn;
}
+ (BOOL)available { return [PGLGRenderer shared].pipeline != nil; }
- (instancetype)initWithFrame:(CGRect)frame {
    if ((self = [super initWithFrame:frame])) {
        self.clipsToBounds = NO; self.userInteractionEnabled = NO;
        _resting = [UIView new]; _resting.userInteractionEnabled = NO;
        _resting.backgroundColor = [UIColor colorWithWhite:1 alpha:0.3];
        _resting.layer.cornerCurve = kCACornerCurveContinuous;
        [self addSubview:_resting];
        _glass = [[PGLGView alloc] initLens];
        _glass.alpha = 0;
        PGSpring g = PGSpringMake(0.25, 1);
        _expansion = PGSS(0, g); _lift = PGSS(0, g);
        for (int i = 0; i < 4; i++) _flex[i] = PGSS(i < 2 ? 1 : 0, g);
    }
    return self;
}
- (void)setDrawUnder:(void (^)(CGContextRef))cb { _drawUnder = [cb copy]; _glass.drawUnder = cb; }
- (void)setItemRects:(NSArray<NSValue *> *)r { _itemRects = [r copy]; _glass.itemRects = r; }
- (void)setBarRect:(CGRect)r { _barRect = r; _glass.barRect = r; }
- (void)setBarColor:(UIColor *)c { _barColor = c; _glass.barColor = c; }
- (void)setCapturing:(void (^)(BOOL))cb { _capturing = [cb copy]; _glass.capturing = cb; }
- (void)setCaptureOnly:(NSArray<UIView *> *)v { _captureOnly = [v copy]; _glass.captureOnly = v; }
- (void)setCaptureRoot:(UIView *)root { _captureRoot = root; _glass.captureRoot = root; _glass.hideWhileCapturing = self; }
- (UIColor *)restingColor { return _resting.backgroundColor; }
- (void)setRestingColor:(UIColor *)c { _resting.backgroundColor = c; }
- (BOOL)lifted { return _link != nil; }
- (double)expansion { return _expansion.x; }   // lifted, or still landing
- (void)layoutSubviews {
    [super layoutSubviews];
    _resting.frame = self.bounds;
    _resting.layer.cornerRadius = MIN(self.bounds.size.width, self.bounds.size.height) / 2;
    _glass.frame = self.bounds;
    _glass.layer.cornerRadius = _resting.layer.cornerRadius;
}
- (void)setTargetFrame:(CGRect)r {
    if (_link && !CGRectEqualToRect(r, _targetFrame) && !CGRectIsEmpty(_targetFrame)) _dragged = YES;
    _targetFrame = r;
    if (!CGRectIsEmpty(r)) _liftSize = r.size;
}
// LiquidLensView::retarget (Large style: expansion and lift on response 0.25, damping 1; lowering the material
// on 0.4 / 1)
- (void)retarget:(BOOL)lifted {
    _liftedState = lifted;
    _lowerTime = lifted ? 0 : CACurrentMediaTime();
    PGSpring g = PGSpringMake(0.25, 1);
    PGSSRetarget(&_expansion, lifted ? 1 : 0, g, 0);
    PGSSRetarget(&_lift, lifted ? 1 : 0, lifted ? g : PGSpringMake(0.4, 1), 0);
    if (lifted) _flexActive = YES;
}
- (void)setLifted:(BOOL)lifted animated:(BOOL)animated alongside:(void (^)(void))along {
    if (lifted) {
        _releasePending = NO; _unliftDeadline = 0; _landed = nil; _lowering = nil;
        if (!_link) {
            CGRect f = self.frame;
            _restSize = f.size;
            if (CGSizeEqualToSize(_liftSize, CGSizeZero)) _liftSize = CGSizeMake(f.size.width + 16, f.size.height + 16);
            _x = PGSS(CGRectGetMidX(f), PGSpringMake(0.4, 0.85)); _y = PGSS(CGRectGetMidY(f), PGSpringMake(0.4, 0.85));
            PGVReset(&_vel); _sampleT = 0; _lastMove = (PGVSample){0}; _dragged = NO;
            if (_glass) {
                _glass.frame = self.bounds; _glass.alpha = 0;
                [self addSubview:_glass]; [_glass setRunning:YES];
            }
            _lastT = 0;
            _link = [CADisplayLink displayLinkWithTarget:self selector:@selector(tick)];
            if (@available(iOS 15.0, *)) _link.preferredFrameRateRange = CAFrameRateRangeMake(80, 120, 120);
            [_link addToRunLoop:NSRunLoop.mainRunLoop forMode:NSRunLoopCommonModes];
        }
        _liftTime = CACurrentMediaTime();
        if (!_liftedState) [self retarget:YES];
        if (!animated) { PGSSSnap(&_expansion, 1); PGSSSnap(&_lift, 1); }
        if (along) along();
    } else {
        if (!_link) { if (along) along(); return; }
        [self landAt:CGRectMake(_x.target - _restSize.width / 2, _y.target - _restSize.height / 2, _restSize.width, _restSize.height)];
        if (along) along();
    }
}
// TabBar: the lens glides to the chosen tab still lifted, and lowers once it's within 8 pt of it
- (void)landAt:(CGRect)rest {
    if (!_link) {
        [UIView performWithoutAnimation:^{ self.bounds = (CGRect){CGPointZero, rest.size}; self.center = CGPointMake(CGRectGetMidX(rest), CGRectGetMidY(rest)); [self layoutIfNeeded]; }];
        void (^l)(void) = _landed; _landed = nil; if (l) l();
        return;
    }
    self.following = NO;
    _restSize = rest.size;
    PGSSRetarget(&_x, CGRectGetMidX(rest), _x.s, 0);
    PGSSRetarget(&_y, CGRectGetMidY(rest), _y.s, 0);
    _releasePending = _liftedState;
    _landTime = CACurrentMediaTime();
    [self requestRelease];
}
- (void)requestRelease {
    if (!_releasePending) return;
    if (hypot(_x.x - _x.target, _y.x - _y.target) >= 8) return;
    _releasePending = NO;
    // LiquidLensView::setLifted: a lowering that comes within the 0.22 s minimum hang time waits for the rest of it
    double now = CACurrentMediaTime(), remainder = 0.22 - (now - _liftTime);
    if (remainder > 0) { _unliftDeadline = now + remainder; return; }
    [self retarget:NO];
    void (^l)(void) = _lowering; _lowering = nil; if (l) l();
}
- (void)tick {
    CFTimeInterval now = CACurrentMediaTime();
    double dt = _lastT > 0 ? MIN(now - _lastT, 1.0 / 20) : 0; _lastT = now;
    // TabBar: the selection follows the finger on response 0.2 while it moves (0.4 otherwise), damping 0.85
    if (self.following && !CGRectIsEmpty(self.targetFrame)) {
        _x.target = CGRectGetMidX(self.targetFrame); _x.running = YES;
        _y.target = CGRectGetMidY(self.targetFrame); _y.running = YES;
    }
    PGSpring ps = PGSpringMake(self.gentle ? 0.5 : (self.following && _dragged ? 0.2 : 0.4), self.gentle ? 0.9 : 0.85);
    _x.s = ps; _y.s = ps;
    BOOL moving = PGSSAdvance(&_x, dt, 0.001, 0.001);
    moving = PGSSAdvance(&_y, dt, 0.001, 0.001) || moving;
    [self requestRelease];
    // the lens's own springs (with the deferred lowering landing exactly on its deadline)
    double before = dt;
    BOOL release = _unliftDeadline > 0 && now >= _unliftDeadline;
    if (release) before = MAX(0, MIN(dt, _unliftDeadline - (now - dt)));
    BOOL ex = PGSSAdvance(&_expansion, before, 1e-5, 1e-4);
    BOOL li = PGSSAdvance(&_lift, before, 1e-5, 1e-4);
    if (release) {
        _unliftDeadline = 0;
        [self retarget:NO];
        void (^l)(void) = _lowering; _lowering = nil; if (l) l();
        ex = PGSSAdvance(&_expansion, dt - before, 1e-5, 1e-4);
        li = PGSSAdvance(&_lift, dt - before, 1e-5, 1e-4);
    }
    if (!_liftedState && !_releasePending && !_unliftDeadline && !ex && !li) _flexActive = NO;
    // the lens rect: resting size grown toward the lifted size by the expansion
    double e = _expansion.x;
    CGSize model = _liftedState ? _liftSize : _restSize;
    double w = MAX(0, _restSize.width + (_liftSize.width - _restSize.width) * e);
    double h = MAX(0, _restSize.height + (_liftSize.height - _restSize.height) * e);
    // FlexInteraction (LiquidLens variant, movement only): squash and stretch from the drawn centre's acceleration
    PGFlexSpec fs = PGFlexSpecFor(model);
    PGVSample mv = {0};
    if (_flexActive) {
        CGPoint drawn = CGPointMake(_x.x + _flex[2].x * _flex[0].x, _y.x + _flex[3].x * _flex[1].x);
        if (!_sampleT || now - _sampleT >= 0.4 / 120) {
            mv = PGVSampleAt(&_vel, drawn, now); _sampleT = now;
            if (fabs(mv.v.x) < 1e-3 && fabs(mv.v.y) < 1e-3) mv.v = CGPointZero;
            if (fabs(mv.a.x) < 1e-3 && fabs(mv.a.y) < 1e-3) mv.a = CGPointZero;
            _lastMove = mv;
        } else mv = _lastMove;
    }
    BOOL rested = YES;
    for (int i = 0; i < 4; i++) rested = !PGSSAdvance(&_flex[i], dt, 1e-5, 1e-4) && rested;
    double tg[4] = {1, 1, 0, 0};
    if (_flexActive && model.width > 0 && model.height > 0) {
        double lx = MAX(fs.minimum, 1 - fs.movement / model.width), ux = MIN(fs.maximum, 1 + fs.movement / model.width);
        double ly = MAX(fs.minimum, 1 - fs.movement / model.height), uy = MIN(fs.maximum, 1 + fs.movement / model.height);
        double ax = mv.a.x / fs.normalization, ay = mv.a.y / fs.normalization;
        double xx = PGSoftLimit(1 + ax * (ux - 1), lx, ux), xy = PGSoftLimit(1 + ax * (ly - 1), ly, uy);
        double yy = PGSoftLimit(1 + ay * (uy - 1), ly, uy), yx = PGSoftLimit(1 + ay * (lx - 1), lx, ux);
        tg[0] = 1 + xx + yx - 2; tg[1] = 1 + xy + yy - 2;
        tg[2] = (1 - xx) * model.width * 0.5 * copysign(1.0, mv.v.x);
        tg[3] = (1 - yy) * model.height * 0.5 * copysign(1.0, mv.v.y);
    }
    PGSpring fsp = _flexActive ? PGSpringMake(fs.trackingResponse, fs.trackingDamping) : PGSpringMake(fs.response, fs.damping);
    BOOL changed = NO;
    for (int i = 0; i < 4; i++) {
        if (tg[i] != _flex[i].target) { changed = YES; PGSSRetarget(&_flex[i], tg[i], fsp, 0); }
        else _flex[i].s = fsp;
    }
    BOOL flexSettled = !changed && rested;
    if (!_flexActive && flexSettled) for (int i = 0; i < 4; i++) PGSSSnap(&_flex[i], i < 2 ? 1 : 0);
    // the drawn (projected) lens
    double sx = _flex[0].x, sy = _flex[1].x;
    CGRect r = CGRectMake(_x.x + _flex[2].x * sx - w * sx / 2, _y.x + _flex[3].x * sy - h * sy / 2, w * sx, h * sy);
    _drawn = r;
    // MaterialView: the glass comes in with the lift (its portal at 4x the lift), the resting fill goes out
    double L = MAX(0, MIN(1, _lift.x));
    _glass.lift = L;
    [UIView performWithoutAnimation:^{
        self.bounds = (CGRect){CGPointZero, r.size};
        self.center = CGPointMake(CGRectGetMidX(r), CGRectGetMidY(r));
        [self layoutIfNeeded];
        self->_glass.alpha = MIN(1, 4 * L);
        self->_resting.alpha = 1 - L < 1.0 / 512 ? 0 : 1 - L;
    }];
    if (self.moved) self.moved(r);
    // 4.4.1: never left half-landed (a glide that can't get within 8 pt lowers anyway; a lowering always ends)
    if (_releasePending && _landTime > 0 && now - _landTime > 0.8) { _releasePending = NO; _unliftDeadline = 0; [self retarget:NO]; void (^l)(void) = _lowering; _lowering = nil; if (l) l(); }
    if (!_liftedState && _lowerTime > 0 && now - _lowerTime > 1.2) { [self finishLanding]; return; }
    BOOL pending = _liftedState || _releasePending || _unliftDeadline > 0 || ex || li || moving || _flexActive || !flexSettled;
    if (!pending) [self finishLanding];
}
- (void)finishLanding {
    [_link invalidate]; _link = nil; _lowerTime = 0; _landTime = 0;
    _liftedState = NO; _releasePending = NO; _unliftDeadline = 0; _flexActive = NO;
    PGSSSnap(&_expansion, 0); PGSSSnap(&_lift, 0); for (int i = 0; i < 4; i++) PGSSSnap(&_flex[i], i < 2 ? 1 : 0);
    void (^lw)(void) = _lowering; _lowering = nil; if (lw) lw();
    _glass.alpha = 0; [_glass setRunning:NO]; [_glass removeFromSuperview];
    _resting.alpha = 1;
    _liftSize = CGSizeZero; _targetFrame = CGRectZero; self.gentle = NO;
    void (^l)(void) = _landed; _landed = nil; if (l) l();
}
- (void)dealloc { [_link invalidate]; }
@end
