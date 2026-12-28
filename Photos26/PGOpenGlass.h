// PGOpenGlass.h — Photos26: a UIKit glass view on OpenGlass's engine (mi11ion, MIT), the ObjC side of its
// OpenGlassView. The engine captures what's under the view from the layer tree and renders Apple-tuned glass.
#import <UIKit/UIKit.h>
#import "OpenGlass/OGGlassConfig.h"

@interface PGOpenGlassView : UIView
@property (nonatomic) OGGlassConfig config;
+ (BOOL)available;   // engine up (Metal shaders compiled)
@end
