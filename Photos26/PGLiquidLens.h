// PGLiquidLens.h — Photos26: the tab bar's liquid glass lens (port of LiquidLensView by Alexey Demin)
#import <UIKit/UIKit.h>

@interface PGLiquidLens : UIView
@property (nonatomic, readonly) BOOL lifted;
@property (nonatomic, strong) UIColor *restingColor;
@property (nonatomic, weak) UIView *captureRoot;   // what the glass shows through (rendered each frame while lifted)
+ (BOOL)available;   // Metal shaders compiled
- (void)setLifted:(BOOL)lifted animated:(BOOL)animated alongside:(void (^)(void))along;
@end
