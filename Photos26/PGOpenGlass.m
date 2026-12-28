// PGOpenGlass.m — Photos26: OpenGlassView (Swift, OpenGlass by mi11ion, MIT) ported to Objective-C, with the
// engine bootstrap compiling OpenGlass's shaders from source (a tweak has no Swift package bundle).
#import "PGOpenGlass.h"
#import "OpenGlass/OGGlassEngine.h"
#import "OpenGlass/OGShaderSource.h"
#import <Metal/Metal.h>

static void PGOGBootstrap(void) {
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        id<MTLDevice> device = MTLCreateSystemDefaultDevice();
        if (!device) return;
        NSError *err = nil;
        id<MTLLibrary> lib = [device newLibraryWithSource:kOGShaderSource options:nil error:&err];
        if (!lib) { NSLog(@"[Photos26] OpenGlass shaders failed: %@", err); return; }
        id<MTLFunction> vert = [lib newFunctionWithName:@"vertexShader"], frag = [lib newFunctionWithName:@"fragmentShader"];
        id<MTLFunction> cv = [lib newFunctionWithName:@"compositorVertexShader"], cf = [lib newFunctionWithName:@"compositorFragmentShader"];
        id<MTLFunction> mbv = [lib newFunctionWithName:@"maskBlitVertexShader"], mbf = [lib newFunctionWithName:@"maskBlitFragmentShader"];
        id<MTLFunction> lum = [lib newFunctionWithName:@"averageLuminance"];
        if (!vert || !frag || !cv || !cf || !mbv || !mbf || !lum) return;
        MTLRenderPipelineDescriptor *gd = [MTLRenderPipelineDescriptor new];
        gd.vertexFunction = vert; gd.fragmentFunction = frag;
        gd.colorAttachments[0].pixelFormat = MTLPixelFormatBGRA8Unorm;
        gd.colorAttachments[0].blendingEnabled = YES;
        gd.colorAttachments[0].sourceRGBBlendFactor = MTLBlendFactorSourceAlpha;
        gd.colorAttachments[0].destinationRGBBlendFactor = MTLBlendFactorOneMinusSourceAlpha;
        gd.colorAttachments[0].sourceAlphaBlendFactor = MTLBlendFactorOne;
        gd.colorAttachments[0].destinationAlphaBlendFactor = MTLBlendFactorOneMinusSourceAlpha;
        id<MTLRenderPipelineState> glass = [device newRenderPipelineStateWithDescriptor:gd error:&err];
        MTLRenderPipelineDescriptor *cd = [MTLRenderPipelineDescriptor new];
        cd.vertexFunction = cv; cd.fragmentFunction = cf;
        cd.colorAttachments[0].pixelFormat = MTLPixelFormatBGRA8Unorm;
        cd.colorAttachments[0].blendingEnabled = YES;
        cd.colorAttachments[0].sourceRGBBlendFactor = MTLBlendFactorOne;
        cd.colorAttachments[0].destinationRGBBlendFactor = MTLBlendFactorOneMinusSourceAlpha;
        cd.colorAttachments[0].sourceAlphaBlendFactor = MTLBlendFactorOne;
        cd.colorAttachments[0].destinationAlphaBlendFactor = MTLBlendFactorOneMinusSourceAlpha;
        id<MTLRenderPipelineState> comp = [device newRenderPipelineStateWithDescriptor:cd error:&err];
        MTLRenderPipelineDescriptor *md = [MTLRenderPipelineDescriptor new];
        md.vertexFunction = mbv; md.fragmentFunction = mbf;
        md.colorAttachments[0].pixelFormat = MTLPixelFormatBGRA8Unorm;
        md.colorAttachments[0].blendingEnabled = YES;
        md.colorAttachments[0].sourceRGBBlendFactor = MTLBlendFactorOne;
        md.colorAttachments[0].destinationRGBBlendFactor = MTLBlendFactorOneMinusSourceAlpha;
        md.colorAttachments[0].sourceAlphaBlendFactor = MTLBlendFactorOne;
        md.colorAttachments[0].destinationAlphaBlendFactor = MTLBlendFactorOneMinusSourceAlpha;
        id<MTLRenderPipelineState> mask = [device newRenderPipelineStateWithDescriptor:md error:&err];
        id<MTLComputePipelineState> lumP = [device newComputePipelineStateWithFunction:lum error:&err];
        if (!glass || !comp || !mask || !lumP) { NSLog(@"[Photos26] OpenGlass pipelines failed: %@", err); return; }
        [OGGlassEngine setupWithDevice:device glassPipeline:glass compositorPipeline:comp maskApplyPipeline:mask lumComputePipeline:lumP];
    });
}

@implementation PGOpenGlassView {
    CAMetalLayer *_ml;
}
+ (BOOL)available { PGOGBootstrap(); return OGGlassEngine.shared != nil; }
- (instancetype)initWithFrame:(CGRect)frame {
    if ((self = [super initWithFrame:frame])) {
        PGOGBootstrap();
        _config = OGGlassConfigDefault();
        self.opaque = NO; self.backgroundColor = UIColor.clearColor; self.clipsToBounds = NO;
        self.userInteractionEnabled = NO;
        OGGlassEngine *e = OGGlassEngine.shared;
        if (e) {
            _ml = [CAMetalLayer layer];
            _ml.device = e.device;
            _ml.pixelFormat = MTLPixelFormatBGRA8Unorm;
            _ml.opaque = NO;
            _ml.framebufferOnly = YES;
            _ml.presentsWithTransaction = YES;
            _ml.contentsScale = UIScreen.mainScreen.scale;
            [self.layer addSublayer:_ml];
        }
    }
    return self;
}
- (void)setConfig:(OGGlassConfig)config {
    _config = config;
    [OGGlassEngine.shared setConfig:_config forView:self];
    [self setNeedsLayout];
}
- (void)layoutSubviews {
    [super layoutSubviews];
    [CATransaction begin]; [CATransaction setDisableActions:YES];
    _ml.frame = self.bounds;
    [CATransaction commit];
    // always a capsule
    CGFloat r = MIN(self.bounds.size.width, self.bounds.size.height) / 2;
    if (fabs(_config.cornerRadius - r) > 0.25) { _config.cornerRadius = (float)r; [OGGlassEngine.shared setConfig:_config forView:self]; }
}
- (void)didMoveToWindow {
    [super didMoveToWindow];
    OGGlassEngine *e = OGGlassEngine.shared;
    if (!e) return;
    if (self.window) {
        _ml.contentsScale = self.window.screen.scale;
        [e registerView:self];
        if (_ml) [e setMetalLayer:_ml forView:self];
        [e setConfig:_config forView:self];
    } else {
        [e unregisterView:self];
    }
}
@end
