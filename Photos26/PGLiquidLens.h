// PGLiquidLens.h — Photos26: the tab bar's liquid glass lens (port of LiquidLensView by Alexey Demin)
#import <UIKit/UIKit.h>

@interface PGLiquidLens : UIView
@property (nonatomic, readonly) BOOL lifted;
@property (nonatomic, strong) UIColor *restingColor;
@property (nonatomic, weak) UIView *captureRoot;   // what the glass shows through (rendered each frame while lifted)
@property (nonatomic) CGRect targetFrame;   // while following, the lens glides here every frame
@property (nonatomic) BOOL following;
@property (nonatomic) BOOL gentle;   // 4.7.3: a tap's glide: the softer selection spring
@property (nonatomic, copy) void (^moved)(CGRect frame);   // each frame while lifted
@property (nonatomic, copy) void (^capturing)(BOOL on);
@property (nonatomic, copy) NSArray<UIView *> *captureOnly;   // 4.7.5: draw only these (children of captureRoot) instead   // around each capture: swap in what the lens should show
@property (nonatomic, copy) void (^drawUnder)(CGContextRef ctx);   // painted under the capture (root coordinates)
@property (nonatomic, copy) NSArray<NSValue *> *itemRects;   // 4.1: the tabs (in the lens's superview), they grow under the lens
@property (nonatomic) CGRect barRect;              // 4.2: the bar (in the lens's superview): the page under the lens
@property (nonatomic, strong) UIColor *barColor;
@property (nonatomic, copy) void (^lowering)(void);   // 4.4: once, when the lens starts lowering onto its tab
@property (nonatomic, copy) void (^landed)(void);     // 4.4: once, when it has fully landed
@property (nonatomic, readonly) double expansion;   // 4.5: 0 resting .. 1 lifted (UiUi expansion spring)
- (void)landAt:(CGRect)rest;   // 4.4: glide (still lifted) to this resting frame, then lower (UiUi's TabBar)
+ (BOOL)available;   // Metal shaders compiled
- (void)setLifted:(BOOL)lifted animated:(BOOL)animated alongside:(void (^)(void))along;
@end
