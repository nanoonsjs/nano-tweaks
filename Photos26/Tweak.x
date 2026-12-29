// Photos26 3.4.3 - made by nano
// 3.4.3: the glass always follows LiquidAss (NanoGlass isn't needed)
// 3.4.2: glass is LiquidAss's own (its blur setting applies); NanoGlass switch turns it on or off
// 3.4.1: glass follows the NanoGlass slider (clear to frosted)
// 3.4: with LiquidAss installed, the bar and buttons are the same liquid glass as MusicPill
// 3.3: the info sheet from 3.2 is gone again (Apple's info panel as before)
// 3.1: glass video player in Recently Deleted; Recover / Delete there use the iOS 26 card; only full-screen photos get framed
// 3.0: Delete grows out of the trash button as an iOS 26 glass card
// 2.9: video player sits lower; with the bars showing the photo is framed with round corners (full screen when you tap)
// 2.8: the look in Camera's photo viewer too (also the camera on the lock screen)
// 2.7: new icon (settings and header)
// 2.6.1: new settings page; Messages' viewer moved to Messages26 (it's Quick Look there, not Photos).
// 2.6: Messages too: the photo/video viewer you open from a chat is Photos' own, so it gets the same glass buttons and video player.
// 2.5.1: back to the 2.3.0 look (the Albums tab changes in 2.4.0 - 2.5.0 are
//        removed); numbered higher so it installs over them.
// 2.3.0: light mode (frosted light glass, dark icons), the photo viewer's top
//        bar is glass again (viewer found without the "Edit" label; Edit stays
//        hidden, it's the bottom sliders icon), liquid drop on Years / Months /
//        Days / All Photos when you switch.
// 2.2.1: works after a reboot: buttons recognised without VoiceOver labels, and
//        the Photos-class hooks keep retrying until Photos has loaded them.
// 2.1.1: the Years/Months/Days bar is styled the moment it appears (hooked
//        directly, no flicker on launch) and the dark backdrop behind it is
//        hidden too.
// 2.1.0: Years / Months / Days / All Photos bar: compact liquid glass pill
//        that hides when you scroll up and bounces back when you scroll down.
// 2.0.2: grid top buttons drawn entirely by us inside Apple's button (Apple's
//        pieces only hidden, never moved or resized): no flicker while
//        scrolling, full "Select" text, gap to ... in Library and Albums.
// 2.0.1: X shows on Cancel, Select bigger and spaced from ..., select bar
//        never flashes when opening a photo (needs Apple's selection label).
// 2.0.0: grid top buttons (PXCuratedLibraryOverlayButton) styled from inside
//        each button: glass Select capsule, glass X for Cancel, bigger glass
//        ... circle, larger touch areas; select bar pinned to a fixed spot
//        on screen (no slide-down when Apple moves the toolbar).
// 1.9.0: select bar draws its own share / trash (pressing Apple's), so Apple
//        rebuilding its buttons can't flicker; bar height locked while
//        selecting; grid top glass removed again (debug map of it instead).
// 1.8.0: no flicker when Select opens (Apple's share / trash icons ride
//        inside the splitting circles), grid top buttons on liquid glass:
//        Select capsule (bigger touch area), Cancel -> glass X, bigger ...
// 1.7.0: select bar like iOS 26 (51pt circles, small round pill that hugs
//        its text, icons centered in their circles, extra ... hidden), the
//        split animation replays every time Select opens, middle pill shows
//        "N Selected" (iOS 16 has no show-only-selected view to open).
// 1.6.0: select mode found by "no thumbnail strip on screen" (the viewer
//        always has one), so no video player / edit there; select bar sized
//        like the tab pill; liquid split animation when Select opens.
// 1.5.0: select mode in the grid gets the iOS 26 bar (glass share / trash
//        circles, "Show Selected (N)" capsule) and no video player; jelly only
//        on share, trash and back; favorite burst animation; the timer shows
//        the length to the hundredth (00:05.83).
// 1.4.0: hold the video slider: the player turns into a big iOS 26 timer
//        (elapsed 00:01.30 on the left, length on the right, thick bar);
//        jelly runs on real spring physics every frame (no more janky
//        restarted animations).
// 1.3.0: thumbnails rounded the moment they appear (PUTilingView hook), smooth
//        slow scrubbing (one seek at a time, chasing the finger), bigger video
//        slider, iOS 26 jelly on every glass button (swells, leans toward your
//        finger, wobbles back), top back / ... circles jelly too.
// 1.2.0: videos stay one thumbnail in the strip (PUScrubberView never
//        expands), playhead hidden, rounded thumbnail tiles, trash circle
//        fixed, white top icons, liquid wobble on the top glass when you
//        swipe to another photo, seamless video looping.
// 1.1.0: rounded iOS 26 thumbnails, playhead line hidden, Recently Deleted
//        (no gray bars, glass Delete / Recover, glass top), back-arrow circle,
//        thumbnail strip map in debug to stop the video frame spread next.
// 1.0.3: the top "..." is now whichever right button isn't Edit, so the top
//        glass (back circle, date capsule, ... circle) shows and Edit hides.
// 1.0.2: no gray bar backgrounds top or bottom, thumbnails always shown,
//        slider moves relative to your drag (like Apple's), Edit found
//        directly when the adjust button is tapped.
// 1.0.1: player capsule only for videos, scrubber finds the real player
//        (asset duration, on-screen layer), Apple's frame strip hidden while
//        ours works, top glass fixed, smaller glass buttons.
// iOS 26 style photo/video viewer for iOS 16 Photos:
//  Bottom: [share circle]  [heart | info | adjust]  [trash circle]
//  Videos: a floating glass player above the thumbnails:
//          [play]  [scrubber]  [mute]
//  Top:    glass circle behind back, glass capsule behind the date,
//          glass circle behind "...", Edit moves to the bottom (adjust).
//
// How it stays safe:
//  - Apple's buttons are never moved or re-laid-out. Their views are hidden
//    with an empty layer mask, and our own buttons call Apple's buttons, so
//    every action (share sheet, delete sheet, favorite...) is Apple's own.
//  - Our views live inside the toolbar / nav bar, so they show and hide with
//    Apple's chrome (tap the photo to hide the bars).
//  - Frames are set only when they change, with a busy flag against re-entry.
#import <UIKit/UIKit.h>
#include "../shared/LGCompat.h"
#include "../shared/NanoGlass.h"
#import <QuartzCore/QuartzCore.h>
#import <AVFoundation/AVFoundation.h>
#import "PGLiquidLens.h"
#import <objc/runtime.h>
#import <objc/message.h>
// Light mode: clear frosted glass, dark icons. Dark mode: dark glass, white icons.
static UIColor *Dyn(UIColor *light, UIColor *dark) {
    return [UIColor colorWithDynamicProvider:^UIColor *(UITraitCollection *tc) { return tc.userInterfaceStyle == UIUserInterfaceStyleDark ? dark : light; }];
}
static UIColor *GIcon(void) { static UIColor *c; if (!c) c = Dyn(UIColor.blackColor, UIColor.whiteColor); return c; }

@interface PUTilingView : UIView @end
@interface PXCuratedLibraryOverlayButton : UIView @end
@interface _PXUIScrollView : UIScrollView @end
@interface _PXCuratedLibraryZoomLevelSegmentedControl : UIView @end
#define DOM_NS @"com.user.photos26"
#define DOM CFSTR("com.user.photos26")
#define NOTIFY CFSTR("com.user.photos26/prefschanged")
#define BOTTOM_TAG 0x50473630
#define TOP_TAG    0x50473631
#define DEBUG_TAG  0x50473632
#define TAB_TAG    0x50473633
#define HEAD_TAG   0x50473634

static BOOL gEnabled = YES, gTopBar = YES, gPlayer = YES, gDebug = NO, gLoop = YES;
static BOOL gTab26 = YES;   // 3.6: iOS 26 tab bar + "Library" header + Years / Months / All in the bar while scrolling
static BOOL gInMessages, gMessagesPref = YES;
static BOOL gInCamera, gCameraPref = YES;
static BOOL gFramePref = YES;
static BOOL gDeleteCardPref = YES;   // 3.0: Delete as a glass card out of the trash button   // 2.9: with the bars showing, the photo sits framed between them with round corners   // 2.8: Camera's photo viewer (also from the lock screen) is Photos' own too   // 2.6: also in Messages (its photo/video viewer is Photos' own)

static const void *kMasked = &kMasked;
static const void *kBusy = &kBusy;
static const void *kStyled = &kStyled;
static const void *kShift = &kShift;

#pragma mark - prefs

// Photos is sandboxed and can't read our prefs through cfprefsd, so read the
// plist file directly (Dopamine keeps tweak prefs under /var/jb), then fall back.
static NSDictionary *ReadPrefsFile(void) {
    NSDictionary *best = nil; NSDate *bestDate = nil;
    for (NSString *dir in @[@"/var/jb/var/mobile/Library/Preferences/", @"/var/mobile/Library/Preferences/"]) {
        NSString *p = [dir stringByAppendingFormat:@"%@.plist", DOM_NS];
        NSDictionary *d = [NSDictionary dictionaryWithContentsOfFile:p];
        if (![d isKindOfClass:[NSDictionary class]]) continue;
        NSDate *m = [[NSFileManager defaultManager] attributesOfItemAtPath:p error:nil][NSFileModificationDate];
        if (!best || (m && bestDate && [m compare:bestDate] == NSOrderedDescending)) { best = d; bestDate = m; }
    }
    return best;
}
static BOOL PrefBool(NSDictionary *f, NSString *key, BOOL def) {
    id v = f[key];
    if (!v) { CFPropertyListRef cf = CFPreferencesCopyAppValue((__bridge CFStringRef)key, DOM); if (cf) v = (__bridge_transfer id)cf; }
    return v ? [v boolValue] : def;
}
static void LoadPrefs(void) {
    CFPreferencesAppSynchronize(DOM);
    NSDictionary *f = ReadPrefsFile();
    gEnabled = PrefBool(f, @"enabled", YES);
    gLGCompatOn = PrefBool(f, @"lgcompat", YES);
    gTopBar  = PrefBool(f, @"topbar", YES);
    gPlayer  = PrefBool(f, @"player", YES);
    gDebug   = PrefBool(f, @"debug", NO);
    gLoop    = PrefBool(f, @"loop", YES);
    gMessagesPref = PrefBool(f, @"messages", YES);
    gCameraPref = PrefBool(f, @"camera", YES);
    gFramePref = PrefBool(f, @"frame", YES);
    gTab26 = PrefBool(f, @"tabbar26", YES);
    // 3.6: with Liquid Glass (nya.lol) Photos26's own glass always wins (it is their glass, put in by Photos26):
    // theirs under ours is hidden, so there's never two (the compatibility switch is for LiquidAss)
    if (LGPresentNya() && !LGPresentLA()) gLGCompatOn = NO;
    gDeleteCardPref = NO;   // 3.5: the glass Delete card is gone: Apple's own delete sheet (works with any liquid glass tweak)
    if (gInMessages && !gInCamera && !gMessagesPref) gEnabled = NO;
    if (gInCamera && !gCameraPref) gEnabled = NO;
}
static void PrefsChanged(CFNotificationCenterRef c, void *o, CFNotificationName n, const void *obj, CFDictionaryRef u) {
    dispatch_async(dispatch_get_main_queue(), ^{ LoadPrefs(); });
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ LoadPrefs(); });
}

#pragma mark - helpers

static id KV(id obj, NSString *key) {
    if (!obj) return nil;
    @try { return [obj valueForKey:key]; } @catch (__unused id e) { return nil; }
}
// Frames are only set when they change; while a view is mid-jelly (has a
// transform) its size and center are set instead, so the wobble isn't broken.
static void SetFrame(UIView *v, CGRect r) {
    if (CGAffineTransformIsIdentity(v.transform)) { if (!CGRectEqualToRect(v.frame, r)) v.frame = r; return; }
    CGRect b = CGRectMake(0, 0, r.size.width, r.size.height);
    if (!CGRectEqualToRect(v.bounds, b)) v.bounds = b;
    CGPoint c = CGPointMake(CGRectGetMidX(r), CGRectGetMidY(r));
    if (!CGPointEqualToPoint(v.center, c)) v.center = c;
}
static void Mask(UIView *v) {
    if (!v || objc_getAssociatedObject(v, kMasked)) return;
    v.layer.mask = [CALayer layer];
    objc_setAssociatedObject(v, kMasked, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}
static void Unmask(UIView *v) {
    if (!v || !objc_getAssociatedObject(v, kMasked)) return;
    v.layer.mask = nil;
    objc_setAssociatedObject(v, kMasked, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

// What a bar item is, from its label and its SF Symbol name.
static NSString *ItemKind(UIBarButtonItem *it) {
    NSMutableString *s = [NSMutableString string];
    if (it.accessibilityLabel) [s appendString:it.accessibilityLabel];
    if (it.title) [s appendString:it.title];
    UIImage *img = it.image;
    UIView *v = KV(it, @"view");
    if (!img && [it.customView isKindOfClass:[UIButton class]]) img = [(UIButton *)it.customView imageForState:UIControlStateNormal];
    if (img) [s appendString:img.description];
    if (v.accessibilityLabel) [s appendString:v.accessibilityLabel];
    // After a reboot VoiceOver labels are empty until accessibility loads, so the
    // system item type and the symbol drawn inside the button count too.
    @try {
        NSNumber *sys = [it valueForKey:@"systemItem"];
        if ([sys isKindOfClass:[NSNumber class]]) switch (sys.integerValue) {
            case UIBarButtonSystemItemAction: [s appendString:@" share"]; break;
            case UIBarButtonSystemItemTrash: [s appendString:@" trash"]; break;
            case UIBarButtonSystemItemPlay: [s appendString:@" play"]; break;
            case UIBarButtonSystemItemPause: [s appendString:@" pause"]; break;
            case UIBarButtonSystemItemEdit: [s appendString:@" edit"]; break;
            default: break;
        }
    } @catch (__unused id e) {}
    if ([v isKindOfClass:[UIView class]]) {
        NSMutableArray *st = [NSMutableArray arrayWithObject:v];
        int g = 0;
        while (st.count && g++ < 40) {
            UIView *x = st.lastObject; [st removeLastObject];
            if ([x isKindOfClass:[UIImageView class]] && ((UIImageView *)x).image) [s appendString:((UIImageView *)x).image.description];
            if ([x isKindOfClass:[UIButton class]] && [(UIButton *)x currentImage]) [s appendString:[(UIButton *)x currentImage].description];
            if ([x isKindOfClass:[UILabel class]] && ((UILabel *)x).text) [s appendString:((UILabel *)x).text];
            [st addObjectsFromArray:x.subviews];
        }
    }
    NSString *l = s.lowercaseString;
    if ([l containsString:@"square.and.arrow.up"] || [l containsString:@"share"]) return @"share";
    if ([l containsString:@"trash"] || [l containsString:@"delete"]) return @"trash";
    if ([l containsString:@"heart"] || [l containsString:@"favorite"]) return @"heart";
    if ([l containsString:@"info"]) return @"info";
    if ([l containsString:@"speaker"] || [l containsString:@"mute"]) return @"mute";
    if ([l containsString:@"pause"] || [l containsString:@"play"]) return @"play";
    if ([l containsString:@"ellipsis"] || [l containsString:@"more"]) return @"more";
    if ([l isEqualToString:@"edit"] || [l hasPrefix:@"edit"]) return @"edit";
    return @"?";
}
static NSString *ItemSymbolText(UIBarButtonItem *it) {
    UIImage *img = it.image;
    if (!img && [it.customView isKindOfClass:[UIButton class]]) img = [(UIButton *)it.customView imageForState:UIControlStateNormal];
    return [img.description lowercaseString] ?: @"";
}

static NSString *gForwardDebug = @"-";
// Press Apple's own bar button.
static void Forward(UIBarButtonItem *it) {
    if (!it) { gForwardDebug = @"no item"; return; }
    if (it.action && it.target) {
        [[UIApplication sharedApplication] sendAction:it.action to:it.target from:it forEvent:nil];
        gForwardDebug = [NSString stringWithFormat:@"action %@", NSStringFromSelector(it.action)]; return;
    }
    if (it.action) {
        [[UIApplication sharedApplication] sendAction:it.action to:nil from:it forEvent:nil];
        gForwardDebug = [NSString stringWithFormat:@"chain %@", NSStringFromSelector(it.action)]; return;
    }
    UIView *v = it.customView ?: KV(it, @"view");
    NSMutableArray *stack = [NSMutableArray arrayWithObject:v ?: [UIView new]];
    while (stack.count) {
        UIView *x = stack.firstObject; [stack removeObjectAtIndex:0];
        if ([x isKindOfClass:[UIControl class]]) {
            [(UIControl *)x sendActionsForControlEvents:UIControlEventTouchUpInside];
            if (@available(iOS 14.0, *)) [(UIControl *)x sendActionsForControlEvents:UIControlEventPrimaryActionTriggered];
            gForwardDebug = [NSString stringWithFormat:@"control %@", NSStringFromClass([x class])]; return;
        }
        [stack addObjectsFromArray:x.subviews];
    }
    if (@available(iOS 14.0, *)) {
        id pa = it.primaryAction;
        SEL s = NSSelectorFromString(@"performWithSender:target:");
        if (pa && [pa respondsToSelector:s]) { ((void (*)(id, SEL, id, id))objc_msgSend)(pa, s, it, nil); gForwardDebug = @"primaryAction"; return; }
    }
    gForwardDebug = @"nothing to press";
}

#pragma mark - glass

@interface PGGlass : UIView
@property (nonatomic, strong) UIVisualEffectView *blur;
@property (nonatomic, strong) CAGradientLayer *rim;
@property (nonatomic, strong) CAShapeLayer *rimMask;
@end
@implementation PGGlass
// Light mode: a soft dark rim and lighter shadow so white glass shows on white.
- (void)registerShade { [self traitCollectionDidChange:nil]; }
- (void)traitCollectionDidChange:(UITraitCollection *)prev {
    [super traitCollectionDidChange:prev];
    BOOL light = self.traitCollection.userInterfaceStyle != UIUserInterfaceStyleDark;
    self.layer.shadowOpacity = light ? 0.12 : 0.25;
    if (light) _rim.colors = @[(id)[UIColor colorWithWhite:0 alpha:0.16].CGColor, (id)[UIColor colorWithWhite:0 alpha:0.06].CGColor,
                               (id)[UIColor colorWithWhite:0 alpha:0.05].CGColor, (id)[UIColor colorWithWhite:0 alpha:0.12].CGColor];
    else _rim.colors = @[(id)[UIColor colorWithWhite:1 alpha:0.42].CGColor, (id)[UIColor colorWithWhite:1 alpha:0.08].CGColor,
                         (id)[UIColor colorWithWhite:1 alpha:0.05].CGColor, (id)[UIColor colorWithWhite:1 alpha:0.28].CGColor];
}
- (instancetype)initWithFrame:(CGRect)f {
    if (!(self = [super initWithFrame:f])) return nil;
    self.userInteractionEnabled = NO;
    _blur = [[UIVisualEffectView alloc] initWithEffect:[UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemUltraThinMaterial]];
    _blur.userInteractionEnabled = NO;
    _blur.clipsToBounds = YES;
    if (@available(iOS 13.0, *)) _blur.layer.cornerCurve = kCACornerCurveContinuous;
    UIView *tint = [UIView new];
    tint.backgroundColor = Dyn([UIColor colorWithWhite:1 alpha:0.30], [UIColor colorWithWhite:0.08 alpha:0.55]);
    tint.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [_blur.contentView addSubview:tint];
    [self addSubview:_blur];
    // Liquid-glass rim: brighter at the top-left and bottom-right edges.
    _rim = [CAGradientLayer layer];
    _rim.colors = @[(id)[UIColor colorWithWhite:1 alpha:0.42].CGColor, (id)[UIColor colorWithWhite:1 alpha:0.08].CGColor,
                    (id)[UIColor colorWithWhite:1 alpha:0.05].CGColor, (id)[UIColor colorWithWhite:1 alpha:0.28].CGColor];
    _rim.locations = @[@0, @0.35, @0.65, @1];
    _rim.startPoint = CGPointMake(0, 0); _rim.endPoint = CGPointMake(1, 1);
    _rimMask = [CAShapeLayer layer];
    _rimMask.fillColor = UIColor.clearColor.CGColor;
    _rimMask.strokeColor = UIColor.blackColor.CGColor;
    _rimMask.lineWidth = 1.1;
    _rim.mask = _rimMask;
    [self.layer addSublayer:_rim];
    self.layer.shadowColor = UIColor.blackColor.CGColor;
    self.layer.shadowOpacity = 0.25;
    [self registerShade];
    self.layer.shadowRadius = 10;
    self.layer.shadowOffset = CGSizeMake(0, 3);
    return self;
}
- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat r = self.bounds.size.height / 2;
    _blur.frame = self.bounds;
    _blur.layer.cornerRadius = r;
    [CATransaction begin]; [CATransaction setDisableActions:YES];
    _rim.frame = self.bounds;
    UIBezierPath *p = [UIBezierPath bezierPathWithRoundedRect:CGRectInset(self.bounds, 0.55, 0.55) cornerRadius:r];
    _rimMask.path = p.CGPath;
    self.layer.shadowPath = [UIBezierPath bezierPathWithRoundedRect:self.bounds cornerRadius:r].CGPath;
    [CATransaction commit];
    // 3.4: with LiquidAss, the same liquid glass as MusicPill
    NGApply(_blur); _rim.opacity = (NGOn() && NGIsGlass(_blur.contentView.subviews.firstObject)) ? 0 : 1;
}
@end

#pragma mark - our buttons

@interface PGButton : UIButton
@property (nonatomic, copy) NSString *kind;
@property (nonatomic, weak) UIView *jelly;      // the glass that wobbles (circles)
@property (nonatomic, weak) UIView *capsule;    // the capsule this button sits in
@property (nonatomic, strong) UIView *bubble;   // glass bubble for capsule buttons
@end

// iOS 26 jelly, on real springs: every frame each view's offset and scale
// move toward a target with stiffness k and damping c. Holding sets snappy
// targets that follow the finger; letting go sets a soft, wobbly spring home.
@interface PGJS : NSObject
@property (nonatomic, weak) UIView *view;
@property (nonatomic) CGFloat x, y, sx, sy, vx, vy, vsx, vsy, tx, ty, tsx, tsy, k, c;
@end
@implementation PGJS
- (instancetype)init { if ((self = [super init])) { _sx = _sy = _tsx = _tsy = 1; _k = 300; _c = 20; } return self; }
@end
static const void *kJS = &kJS;
static NSHashTable *gJSActive;
static CADisplayLink *gJSLink;
@interface PGJSTicker : NSObject
+ (instancetype)shared;
@end
@implementation PGJSTicker
+ (instancetype)shared { static PGJSTicker *t; static dispatch_once_t o; dispatch_once(&o, ^{ t = [PGJSTicker new]; }); return t; }
- (void)step:(CADisplayLink *)l {
    CGFloat dt = l.targetTimestamp - l.timestamp;
    if (dt <= 0 || dt > 0.05) dt = 1.0 / 120;
    for (PGJS *s in [gJSActive allObjects]) {
        UIView *v = s.view;
        if (!v) { [gJSActive removeObject:s]; continue; }
        int n = 4; CGFloat h = dt / n;
        for (int i = 0; i < n; i++) {
            s.vx += (-s.k * (s.x - s.tx) - s.c * s.vx) * h;     s.x += s.vx * h;
            s.vy += (-s.k * (s.y - s.ty) - s.c * s.vy) * h;     s.y += s.vy * h;
            s.vsx += (-s.k * (s.sx - s.tsx) - s.c * s.vsx) * h; s.sx += s.vsx * h;
            s.vsy += (-s.k * (s.sy - s.tsy) - s.c * s.vsy) * h; s.sy += s.vsy * h;
        }
        BOOL done = fabs(s.x - s.tx) < 0.05 && fabs(s.y - s.ty) < 0.05 && fabs(s.sx - s.tsx) < 0.001 && fabs(s.sy - s.tsy) < 0.001 &&
                    fabs(s.vx) < 0.1 && fabs(s.vy) < 0.1 && fabs(s.vsx) < 0.005 && fabs(s.vsy) < 0.005;
        if (done) { s.x = s.tx; s.y = s.ty; s.sx = s.tsx; s.sy = s.tsy; s.vx = s.vy = s.vsx = s.vsy = 0; [gJSActive removeObject:s]; }
        v.transform = CGAffineTransformScale(CGAffineTransformMakeTranslation(s.x, s.y), s.sx, s.sy);
    }
    if (!gJSActive.count) { [gJSLink invalidate]; gJSLink = nil; }
}
@end
static void JellyTo(UIView *v, CGFloat tx, CGFloat ty, CGFloat sx, CGFloat sy, CGFloat k, CGFloat c) {
    if (!v) return;
    PGJS *s = objc_getAssociatedObject(v, kJS);
    if (!s) {
        s = [PGJS new]; s.view = v;
        CGAffineTransform t0 = v.transform;   // start from wherever it is now
        s.x = t0.tx; s.y = t0.ty; s.sx = sqrt(t0.a * t0.a + t0.c * t0.c); s.sy = sqrt(t0.b * t0.b + t0.d * t0.d);
        objc_setAssociatedObject(v, kJS, s, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
    s.tx = tx; s.ty = ty; s.tsx = sx; s.tsy = sy; s.k = k; s.c = c;
    if (!gJSActive) gJSActive = [NSHashTable hashTableWithOptions:NSPointerFunctionsStrongMemory];
    [gJSActive addObject:s];
    if (!gJSLink) {
        gJSLink = [CADisplayLink displayLinkWithTarget:[PGJSTicker shared] selector:@selector(step:)];
        if (@available(iOS 15.0, *)) gJSLink.preferredFrameRateRange = CAFrameRateRangeMake(60, 120, 120);
        [gJSLink addToRunLoop:[NSRunLoop mainRunLoop] forMode:NSRunLoopCommonModes];
    }
}
static void JellyPress(UIView *g) { JellyTo(g, 0, 0, 1.16, 1.16, 380, 21); }
// Lean toward the finger (rubber-banded) and stretch along the drag.
static void JellyFollow(UIView *g, CGPoint off) {
    CGFloat ax = tanh(off.x / 55), ay = tanh(off.y / 55);
    CGFloat sx = 1.16 + 0.09 * fabs(ax) - 0.05 * fabs(ay);
    CGFloat sy = 1.16 + 0.09 * fabs(ay) - 0.05 * fabs(ax);
    JellyTo(g, 11 * ax, 9 * ay, sx, sy, 520, 30);
}
static void JellyRelease(UIView *g) { JellyTo(g, 0, 0, 1, 1, 210, 8.5); }

@implementation PGButton
- (UIView *)jellyTarget {
    if (self.jelly) return self.jelly;
    if (!self.bubble) {
        PGGlass *b = [PGGlass new];
        b.accessibilityIdentifier = @"bubble";
        b.alpha = 0;
        self.bubble = b;
    }
    if (self.bubble.superview != self.superview) [self.superview insertSubview:self.bubble belowSubview:self];
    CGFloat d = MIN(self.bounds.size.width, self.bounds.size.height) - 2;
    self.bubble.bounds = CGRectMake(0, 0, d, d);
    self.bubble.center = self.center;
    return self.bubble;
}
- (BOOL)jellyOK { return [self.kind isEqualToString:@"share"] || [self.kind isEqualToString:@"trash"]; }
- (BOOL)beginTrackingWithTouch:(UITouch *)t withEvent:(UIEvent *)e {
    if (![self jellyOK]) {
        [UIView animateWithDuration:0.12 delay:0 options:UIViewAnimationOptionAllowUserInteraction | UIViewAnimationOptionBeginFromCurrentState animations:^{ self.alpha = 0.5; } completion:nil];
        return [super beginTrackingWithTouch:t withEvent:e];
    }
    UIView *g = [self jellyTarget];
    if (g == self.bubble) [UIView animateWithDuration:0.15 animations:^{ self.bubble.alpha = 1; }];
    JellyPress(g);
    JellyTo(self, 0, 0, 1.08, 1.08, 380, 22);
    if (self.capsule) JellyTo(self.capsule, 0, 0, 1.03, 1.03, 320, 20);
    return [super beginTrackingWithTouch:t withEvent:e];
}
- (BOOL)continueTrackingWithTouch:(UITouch *)t withEvent:(UIEvent *)e {
    if (![self jellyOK]) return [super continueTrackingWithTouch:t withEvent:e];
    CGPoint p = [t locationInView:self];
    CGPoint off = CGPointMake(p.x - self.bounds.size.width / 2, p.y - self.bounds.size.height / 2);
    JellyFollow([self jellyTarget], off);
    JellyTo(self, 6 * tanh(off.x / 55), 5 * tanh(off.y / 55), 1.08, 1.08, 520, 30);
    return [super continueTrackingWithTouch:t withEvent:e];
}
- (void)letGo {
    if (![self jellyOK]) {
        [UIView animateWithDuration:0.25 delay:0 options:UIViewAnimationOptionAllowUserInteraction | UIViewAnimationOptionBeginFromCurrentState animations:^{ self.alpha = 1; } completion:nil];
        return;
    }
    UIView *g = [self jellyTarget];
    JellyRelease(g);
    JellyRelease(self);
    if (self.capsule) JellyRelease(self.capsule);
    if (g == self.bubble) [UIView animateWithDuration:0.3 delay:0.22 options:UIViewAnimationOptionAllowUserInteraction animations:^{ self.bubble.alpha = 0; } completion:nil];
}
- (void)endTrackingWithTouch:(UITouch *)t withEvent:(UIEvent *)e { [super endTrackingWithTouch:t withEvent:e]; [self letGo]; }
- (void)cancelTrackingWithEvent:(UIEvent *)e { [super cancelTrackingWithEvent:e]; [self letGo]; }
@end

// Jelly for Apple's own top buttons (back, ...): our glass circle wobbles.
@interface PGTopJelly : NSObject <UIGestureRecognizerDelegate>
+ (instancetype)shared;
@end
static const void *kJellyGlass = &kJellyGlass;
@implementation PGTopJelly
+ (instancetype)shared { static PGTopJelly *t; static dispatch_once_t o; dispatch_once(&o, ^{ t = [PGTopJelly new]; }); return t; }
- (BOOL)gestureRecognizer:(UIGestureRecognizer *)a shouldRecognizeSimultaneouslyWithGestureRecognizer:(UIGestureRecognizer *)b { return YES; }
- (void)press:(UILongPressGestureRecognizer *)g {
    UIView *glass = objc_getAssociatedObject(g.view, kJellyGlass);
    if (!glass) return;
    CGPoint p = [g locationInView:glass];
    CGPoint off = CGPointMake(p.x - glass.bounds.size.width / 2, p.y - glass.bounds.size.height / 2);
    if (g.state == UIGestureRecognizerStateBegan) JellyPress(glass);
    else if (g.state == UIGestureRecognizerStateChanged) JellyFollow(glass, off);
    else if (g.state >= UIGestureRecognizerStateEnded) JellyRelease(glass);
}
@end
static void AddTopJelly(UIView *v, UIView *glass) {
    if (!v || !glass) return;
    objc_setAssociatedObject(v, kJellyGlass, glass, OBJC_ASSOCIATION_ASSIGN);
    for (UIGestureRecognizer *g in v.gestureRecognizers) if (g.delegate == (id)[PGTopJelly shared]) return;
    UILongPressGestureRecognizer *lp = [[UILongPressGestureRecognizer alloc] initWithTarget:[PGTopJelly shared] action:@selector(press:)];
    lp.minimumPressDuration = 0;
    lp.cancelsTouchesInView = NO;
    lp.delaysTouchesEnded = NO;
    lp.delegate = [PGTopJelly shared];
    [v addGestureRecognizer:lp];
}

static UIImage *Sym(NSString *name, CGFloat size) {
    UIImageSymbolConfiguration *c = [UIImageSymbolConfiguration configurationWithPointSize:size weight:UIImageSymbolWeightMedium];
    return [UIImage systemImageNamed:name withConfiguration:c];
}


// Container that only catches touches on our buttons and the scrubber.
@interface PGPass : UIView @end
@implementation PGPass
- (UIView *)hitTest:(CGPoint)p withEvent:(UIEvent *)e {
    if (self.hidden || self.alpha < 0.01) return nil;
    for (UIView *s in [self.subviews reverseObjectEnumerator]) {
        if (s.hidden || s.alpha < 0.01 || !s.userInteractionEnabled) continue;
        UIView *h = [s hitTest:[self convertPoint:p toView:s] withEvent:e];
        if (h) return h;
    }
    return nil;
}
@end

#pragma mark - state

static __weak UIToolbar *gToolbar;
static __weak UINavigationBar *gNavBar;
static __weak UIBarButtonItem *gEditItem;
static NSMutableDictionary *gItems;        // kind -> weak box of Apple's item
static __weak AVPlayer *gAVPlayer;
static CADisplayLink *gLink;
static BOOL gScrubbing;
static void LayoutBottom(UIToolbar *tb);
static __weak UIToolbar *gToolbarFwd;
static NSString *Clock(double s, BOOL hundredths) {
    if (!(s >= 0)) s = 0;
    int m = (int)(s / 60), sec = (int)s % 60;
    if (hundredths) return [NSString stringWithFormat:@"%02d:%02d.%02d", m, sec, (int)((s - floor(s)) * 100)];
    int ts = (int)round(s);
    return [NSString stringWithFormat:@"%02d:%02d", ts / 60, ts % 60];
}
static NSString *gBottomDebug = @"-", *gTopDebug = @"-", *gVideoDebug = @"-";

@interface PGBox : NSObject
@property (nonatomic, weak) id obj;
@end
@implementation PGBox
@end

static UIBarButtonItem *AppleItem(NSString *kind) { return ((PGBox *)gItems[kind]).obj; }

@interface PGTarget : NSObject
+ (instancetype)shared;
@end

static void StartLink(void);

#pragma mark - video player (AVPlayer from the visible AVPlayerLayer)

static double Dur(AVPlayer *p) {
    CMTime d = p.currentItem.duration;
    if (CMTIME_IS_NUMERIC(d) && CMTimeGetSeconds(d) > 0) return CMTimeGetSeconds(d);
    // The asset's length (looked up once per item, it can be slow).
    static const void *kDur = &kDur;
    AVPlayerItem *it = p.currentItem;
    if (!it) return 0;
    NSNumber *c = objc_getAssociatedObject(it, kDur);
    if (c) return c.doubleValue;
    d = it.asset.duration;
    double s = (CMTIME_IS_NUMERIC(d) && CMTimeGetSeconds(d) > 0) ? CMTimeGetSeconds(d) : 0;
    objc_setAssociatedObject(it, kDur, @(s), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    return s;
}

static NSString *gPlayersDebug = @"";
// The player on screen: among all AVPlayerLayers, the visible one over the
// middle of the screen with a real length; playing ones win.
static AVPlayer *CurrentPlayer(UIWindow *w) {
    if (!w) return nil;
    NSMutableArray *found = [NSMutableArray array];
    NSMutableArray *stack = [NSMutableArray arrayWithObject:w.layer];
    int guard = 0;
    while (stack.count && guard++ < 8000) {
        CALayer *l = stack.lastObject; [stack removeLastObject];
        if (l.hidden || l.opacity < 0.01) continue;
        if ([l isKindOfClass:[AVPlayerLayer class]] && ((AVPlayerLayer *)l).player) [found addObject:l];
        if (l.sublayers.count) [stack addObjectsFromArray:l.sublayers];
    }
    CGPoint mid = CGPointMake(CGRectGetMidX(w.bounds), CGRectGetMidY(w.bounds));
    AVPlayer *best = nil; int bestScore = -1;
    NSMutableArray *dbg = [NSMutableArray array];
    for (AVPlayerLayer *l in found) {
        AVPlayer *p = l.player;
        CGRect f = [l convertRect:l.bounds toLayer:w.layer];
        int score = 0;
        if (CGRectContainsPoint(f, mid)) score += 4;
        if (CGRectIntersectsRect(f, w.bounds) && f.size.width > 50) score += 2;
        if (Dur(p) > 0) score += 3;
        if (p.rate > 0) score += 1;
        if (dbg.count < 4) [dbg addObject:[NSString stringWithFormat:@"[%.1f/%.1f r%.0f s%d %.0fx%.0f]", CMTimeGetSeconds(p.currentTime), Dur(p), p.rate, score, f.size.width, f.size.height]];
        if (score > bestScore) { bestScore = score; best = p; }
    }
    gPlayersDebug = [NSString stringWithFormat:@"%lu layers %@", (unsigned long)found.count, [dbg componentsJoinedByString:@""]];
    return best;
}

#pragma mark - bottom bar

static PGGlass *GlassIn(UIView *c, NSString *key) {
    for (UIView *v in c.subviews) if ([v isKindOfClass:[PGGlass class]] && [v.accessibilityIdentifier isEqualToString:key]) return (PGGlass *)v;
    PGGlass *g = [PGGlass new];
    g.accessibilityIdentifier = key;
    LGCompatRegister(g);
    [c insertSubview:g atIndex:0];
    return g;
}

static PGButton *ButtonIn(UIView *c, NSString *kind) {
    for (UIView *v in c.subviews) if ([v isKindOfClass:[PGButton class]] && [((PGButton *)v).kind isEqualToString:kind]) return (PGButton *)v;
    PGButton *b = [PGButton buttonWithType:UIButtonTypeSystem];
    b.kind = kind;
    b.tintColor = GIcon();
    [b addTarget:[PGTarget shared] action:@selector(down:) forControlEvents:UIControlEventTouchDown | UIControlEventTouchDragEnter];
    [b addTarget:[PGTarget shared] action:@selector(up:) forControlEvents:UIControlEventTouchUpOutside | UIControlEventTouchCancel | UIControlEventTouchDragExit];
    [b addTarget:[PGTarget shared] action:@selector(tap:) forControlEvents:UIControlEventTouchUpInside];
    [c addSubview:b];
    return b;
}

static void SetSym(PGButton *b, NSString *name, CGFloat size) {
    if ([b.accessibilityValue isEqualToString:name]) return;
    b.accessibilityValue = name;
    UIImage *img = Sym(name, size);
    [UIView transitionWithView:b duration:0.18 options:UIViewAnimationOptionTransitionCrossDissolve | UIViewAnimationOptionAllowUserInteraction animations:^{
        [b setImage:img forState:UIControlStateNormal];
    } completion:nil];
}

@interface PGScrubber : UIView
@property (nonatomic, strong) UIView *track, *fill;
@property (nonatomic) CGFloat progress;
@end
@implementation PGScrubber
- (instancetype)initWithFrame:(CGRect)f {
    if (!(self = [super initWithFrame:f])) return nil;
    _track = [UIView new]; _track.backgroundColor = Dyn([UIColor colorWithWhite:0 alpha:0.18], [UIColor colorWithWhite:1 alpha:0.28]); _track.userInteractionEnabled = NO;
    _fill = [UIView new]; _fill.backgroundColor = Dyn([UIColor colorWithWhite:0 alpha:0.85], [UIColor colorWithWhite:1 alpha:0.92]); _fill.userInteractionEnabled = NO;
    [self addSubview:_track]; [_track addSubview:_fill];
    _track.clipsToBounds = YES;
    UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(pan:)];
    [self addGestureRecognizer:pan];

    return self;
}
- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat h = gScrubbing ? 16 : 9;
    _track.frame = CGRectMake(0, (self.bounds.size.height - h) / 2, self.bounds.size.width, h);
    _track.layer.cornerRadius = h / 2;
    _fill.frame = CGRectMake(0, 0, MAX(h, _track.bounds.size.width * _progress), h);
    _fill.layer.cornerRadius = h / 2;
}
- (void)setProgress:(CGFloat)p { _progress = MAX(0, MIN(1, p)); [self setNeedsLayout]; }
// Seek smoothly: only one seek runs at a time; when it lands, jump to wherever
// the finger is now. Slow drags stay smooth and precise.
static double gPendingSeek = -1;
static BOOL gSeeking;
static void ChaseSeek(void) {
    AVPlayer *pl = gAVPlayer;
    if (!pl || gPendingSeek < 0) { gSeeking = NO; return; }
    gSeeking = YES;
    double target = gPendingSeek; gPendingSeek = -1;
    CMTime tol = CMTimeMakeWithSeconds(1.0 / 60, 600);
    [pl seekToTime:CMTimeMakeWithSeconds(target, 600) toleranceBefore:tol toleranceAfter:tol completionHandler:^(BOOL done) {
        dispatch_async(dispatch_get_main_queue(), ^{ gSeeking = NO; if (gPendingSeek >= 0) ChaseSeek(); });
    }];
}
static void SeekTo(double s) { gPendingSeek = s; if (!gSeeking) ChaseSeek(); }

// Like Apple's: the bar moves by how far you drag, not to where your finger is.
- (void)pan:(UIPanGestureRecognizer *)g {
    static CGFloat start;
    static BOOL wasPlaying;
    AVPlayer *pl = gAVPlayer;
    if (g.state == UIGestureRecognizerStateBegan) {
        gScrubbing = YES;
        start = self.progress;
        wasPlaying = pl.rate > 0;
        if (wasPlaying) pl.rate = 0;    // hold the picture still while scrubbing
        // The player grows into the iOS 26 timer.
        [UIView animateWithDuration:0.5 delay:0 usingSpringWithDamping:0.68 initialSpringVelocity:0.6 options:UIViewAnimationOptionAllowUserInteraction | UIViewAnimationOptionBeginFromCurrentState animations:^{
            UIToolbar *tb = gToolbarFwd; if (tb) LayoutBottom(tb);
            [self.superview layoutIfNeeded]; [self setNeedsLayout]; [self layoutIfNeeded];
        } completion:nil];
    }
    CGFloat dx = [g translationInView:self].x;
    self.progress = start + dx / MAX(1, self.bounds.size.width);
    [self layoutIfNeeded];
    double dur = Dur(pl);
    if (pl && dur > 0) SeekTo(dur * self.progress);
    for (UIView *v in self.superview.subviews) if ([v isKindOfClass:[UILabel class]]) {
        UILabel *l = (UILabel *)v;
        if ([l.accessibilityIdentifier isEqualToString:@"elapsed"]) l.text = Clock(dur * self.progress, YES);
        else if ([l.accessibilityIdentifier isEqualToString:@"total"]) l.text = Clock(dur, YES);
    }
    if (g.state == UIGestureRecognizerStateEnded || g.state == UIGestureRecognizerStateCancelled || g.state == UIGestureRecognizerStateFailed) {
        gScrubbing = NO;
        if (wasPlaying) dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.12 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ [pl play]; });
        [UIView animateWithDuration:0.55 delay:0 usingSpringWithDamping:0.62 initialSpringVelocity:0.6 options:UIViewAnimationOptionAllowUserInteraction | UIViewAnimationOptionBeginFromCurrentState animations:^{
            UIToolbar *tb = gToolbarFwd; if (tb) LayoutBottom(tb);
            [self setNeedsLayout]; [self layoutIfNeeded];
        } completion:nil];
    }
}
@end

static UIView *FindFilmstrip(UIView *v, int d) {
    if (d > 18) return nil;
    CGFloat W = UIScreen.mainScreen.bounds.size.width;
    for (UIView *s in v.subviews) {
        NSString *n = NSStringFromClass([s class]);
        if (([n containsString:@"Scrubber"] || [n containsString:@"Filmstrip"]) && s.bounds.size.width >= W * 0.8 && s.bounds.size.height >= 20 && s.bounds.size.height <= 120 && !s.hidden && s.alpha > 0.01) return s;
        UIView *r = FindFilmstrip(s, d + 1);
        if (r) return r;
    }
    return nil;
}

static BOOL gTextMode;
static BOOL gWasSelect;   // the select bar is already showing (no split animation)
// Is the photo viewer's thumbnail strip anywhere in this window (shown or not)?
static BOOL HasScrubber(UIWindow *w) {
    static __weak UIView *cached;
    static CFTimeInterval last; static BOOL lastAnswer;
    UIView *c = cached;
    if (c && c.window == w) return YES;
    CFTimeInterval now = CACurrentMediaTime();
    if (now - last < 0.4 && lastAnswer) return YES;
    last = now;
    Class sc = NSClassFromString(@"PUScrubberView");
    NSMutableArray *stack = [NSMutableArray arrayWithObject:w ?: [UIView new]];
    int guard = 0;
    while (stack.count && guard++ < 8000) {
        UIView *v = stack.lastObject; [stack removeLastObject];
        if ((sc && [v isKindOfClass:sc]) || [NSStringFromClass([v class]) containsString:@"Filmstrip"]) { cached = v; lastAnswer = YES; return YES; }
        [stack addObjectsFromArray:v.subviews];
    }
    lastAnswer = NO;
    return NO;
}
static UIView *TextGlyph(UIView *v, int d) {
    for (UIView *s in v.subviews) {
        if (s.hidden || s.alpha < 0.01) continue;
        if ([s isKindOfClass:[UILabel class]] && ((UILabel *)s).text.length) return s;
        if (d < 5) { UIView *g = TextGlyph(s, d + 1); if (g) return g; }
    }
    return nil;
}

static PGPass *EnsureContainer(UIToolbar *tb) {
    PGPass *c = (PGPass *)[tb viewWithTag:BOTTOM_TAG];
    if (c.superview != tb) c = nil;
    if (!c) {
        c = [PGPass new];
        c.tag = BOTTOM_TAG;
        [tb addSubview:c];
    }
    __weak UIToolbar *wt = tb;
    if (!objc_getAssociatedObject(tb, kStyled)) dispatch_async(dispatch_get_main_queue(), ^{
        UIToolbar *t = wt;
        if (!t || objc_getAssociatedObject(t, kStyled)) return;
        objc_setAssociatedObject(t, kStyled, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        UIToolbarAppearance *a = [UIToolbarAppearance new];
        [a configureWithTransparentBackground];
        t.standardAppearance = a; t.compactAppearance = a; t.scrollEdgeAppearance = a; t.compactScrollEdgeAppearance = a;
        t.tintColor = GIcon();
    });
    c.hidden = NO;
    if (tb.clipsToBounds) tb.clipsToBounds = NO;
    return c;
}


// In Messages only Photos' own viewer gets the look: a bar counts when a Photos (PU...) view
// controller is above it, or one of its children is (Messages wraps Photos' one-up viewer).
static BOOL PUName(UIViewController *vc) {
    NSString *n = NSStringFromClass(vc.class);
    return [n hasPrefix:@"PU"] || [n containsString:@"OneUp"] || [n hasPrefix:@"PX"];
}
static BOOL InPhotosViewer(UIView *bar) {
    if (!gInMessages) return YES;
    int guard = 0;
    for (UIResponder *r = bar; r && guard++ < 80; r = r.nextResponder) {
        if (![r isKindOfClass:[UIViewController class]]) continue;
        UIViewController *vc = (UIViewController *)r;
        if (PUName(vc)) return YES;
        for (UIViewController *ch in vc.childViewControllers) { if (PUName(ch)) return YES; for (UIViewController *g in ch.childViewControllers) if (PUName(g)) return YES; }
    }
    return NO;
}
// The glass video player (also used in Recently Deleted's text-button bar)
static void LayoutVideo(UIToolbar *tb, UIView *c, CGFloat W) {
    // Video player capsule (only for videos: Apple shows play/pause then).
    // Videos only: Apple's play button is really showing (photos can keep a hidden one).
    UIBarButtonItem *playItem = AppleItem(@"play");
    UIView *pv = KV(playItem, @"view");
    BOOL video = gPlayer && playItem && playItem.enabled && pv.window && !pv.hidden && pv.alpha > 0.01 && pv.bounds.size.width > 2;
    for (UIView *p = pv.superview; p && p != tb && video; p = p.superview) if (p.hidden || p.alpha < 0.01) video = NO;
    gBottomDebug = [gBottomDebug stringByAppendingFormat:@" video=%d", video];
    static __weak UIView *gFilm;
    UIView *film = FindFilmstrip(tb.window, 0);
    if (film) gFilm = film;
    // Apple's own frame strip goes away while our scrubber has a real player.
    AVPlayer *pl = gAVPlayer;
    BOOL ours = video && pl && Dur(pl) > 0;
    (void)ours;
    if (gFilm) Unmask(gFilm);   // thumbnails always stay
    PGGlass *gv = GlassIn(c, @"video");
    PGButton *bPlay = ButtonIn(c, @"play"), *bMute = ButtonIn(c, @"mute");
    PGScrubber *scrub = nil;
    for (UIView *v in c.subviews) if ([v isKindOfClass:[PGScrubber class]]) scrub = (PGScrubber *)v;
    if (!scrub) { scrub = [PGScrubber new]; [c addSubview:scrub]; }
    gv.hidden = bPlay.hidden = bMute.hidden = scrub.hidden = !video;
    if (video) {
        CGFloat filmTop = film ? [film convertRect:film.bounds toView:tb].origin.y : -58;
        CGFloat VD = 54;
        CGFloat vy = MIN(filmTop, -40) + 16 - VD;   // 2.9: lower, close to the thumbnails
        CGFloat vx = 22, vw = W - vx * 2;
        gToolbarFwd = tb;
        UILabel *le = nil, *lt = nil;
        for (UIView *v in c.subviews) if ([v isKindOfClass:[UILabel class]]) {
            if ([v.accessibilityIdentifier isEqualToString:@"elapsed"]) le = (UILabel *)v;
            if ([v.accessibilityIdentifier isEqualToString:@"total"]) lt = (UILabel *)v;
        }
        if (!le) { le = [UILabel new]; le.accessibilityIdentifier = @"elapsed"; [c addSubview:le]; }
        if (!lt) { lt = [UILabel new]; lt.accessibilityIdentifier = @"total"; lt.textAlignment = NSTextAlignmentRight; [c addSubview:lt]; }
        for (UILabel *l in @[le, lt]) {
            l.font = [UIFont monospacedDigitSystemFontOfSize:19 weight:UIFontWeightSemibold];
            l.textColor = GIcon();
            l.userInteractionEnabled = NO;
        }
        if (gScrubbing) {
            // iOS 26 timer: taller capsule, times on top, a thick bar across the bottom.
            CGFloat TH = 80, ty = vy + VD - TH;
            SetFrame(gv, CGRectMake(vx, ty, vw, TH));
            SetFrame(le, CGRectMake(vx + 24, ty + 12, vw / 2 - 24, 26));
            SetFrame(lt, CGRectMake(vx + vw / 2, ty + 12, vw / 2 - 24, 26));
            le.alpha = lt.alpha = 1;
            bPlay.alpha = bMute.alpha = 0;
            bPlay.transform = bMute.transform = CGAffineTransformMakeScale(0.5, 0.5);
            SetFrame(scrub, CGRectMake(vx + 22, ty + 40, vw - 44, 34));
            le.hidden = lt.hidden = NO;
            gv.hidden = NO;
            StartLink();
            return;
        }
        le.alpha = lt.alpha = 0;
        if (bPlay.alpha < 1) { bPlay.alpha = bMute.alpha = 1; bPlay.transform = bMute.transform = CGAffineTransformIdentity; }
        SetFrame(le, CGRectMake(vx + 24, vy + 6, vw / 2 - 24, 26));
        SetFrame(lt, CGRectMake(vx + vw / 2, vy + 6, vw / 2 - 24, 26));
        SetFrame(gv, CGRectMake(vx, vy, vw, VD));
        bPlay.capsule = bMute.capsule = gv;
        BOOL playing = [ItemSymbolText(AppleItem(@"play")) containsString:@"pause"];
        SetSym(bPlay, playing ? @"pause.fill" : @"play.fill", 21);
        NSString *m = ItemSymbolText(AppleItem(@"mute"));
        SetSym(bMute, ([m containsString:@"slash"] || [m containsString:@"mute"]) ? @"speaker.slash.fill" : @"speaker.wave.2.fill", 18);
        bMute.hidden = !AppleItem(@"mute");
        SetFrame(bPlay, CGRectMake(vx + 5, vy + 2, 50, VD - 4));
        SetFrame(bMute, CGRectMake(vx + vw - 55, vy + 2, 50, VD - 4));
        CGFloat sx = vx + 60, ex = vx + vw - (AppleItem(@"mute") ? 62 : 22);
        SetFrame(scrub, CGRectMake(sx, vy, ex - sx, VD));
        StartLink();
    }
}
static void LayoutBottom(UIToolbar *tb) {
    PGPass *c = (PGPass *)[tb viewWithTag:BOTTOM_TAG];
    if (c.superview != tb) c = nil;
    if (!gEnabled) { c.hidden = YES; for (UIBarButtonItem *it in tb.items) Unmask(KV(it, @"view")); return; }
    if (gInMessages && !InPhotosViewer(tb)) { if (c) { c.hidden = YES; for (UIBarButtonItem *it in tb.items) Unmask(KV(it, @"view")); } return; }

    // Which of Apple's buttons are here?
    NSMutableDictionary *found = [NSMutableDictionary dictionary];
    NSMutableArray *kinds = [NSMutableArray array];
    for (UIBarButtonItem *it in tb.items) {
        UIView *v = KV(it, @"view");
        if (![v isKindOfClass:[UIView class]] || !v.window) continue;
        NSString *k = ItemKind(it);
        [kinds addObject:k];
        if (![k isEqualToString:@"?"]) { PGBox *b = [PGBox new]; b.obj = it; found[k] = b; }
    }
    // Recently Deleted and similar: text buttons (Delete / Recover) in the viewer.
    NSMutableArray *textViews = [NSMutableArray array];
    for (UIBarButtonItem *it in tb.items) {
        UIView *v = KV(it, @"view");
        if (!v.window || v.hidden) continue;
        UIView *g = TextGlyph(v, 0);
        if (g) [textViews addObject:g];
    }
    if (gEnabled && !found[@"share"] && textViews.count && FindFilmstrip(tb.window, 0)) {
        for (UIBarButtonItem *it in tb.items) Unmask(KV(it, @"view"));
        c = EnsureContainer(tb);
        gToolbar = tb; gTextMode = YES;
        for (UIView *v in c.subviews) v.hidden = !([v isKindOfClass:[PGGlass class]] && [v.accessibilityIdentifier hasPrefix:@"txt"]);
        int i = 0;
        for (UIView *g in textViews) {
            PGGlass *gl = GlassIn(c, [NSString stringWithFormat:@"txt%d", i++]);
            gl.hidden = NO;
            CGRect r = [g convertRect:g.bounds toView:c];
            CGFloat w = r.size.width + 40, h = 44;
            SetFrame(gl, CGRectMake(round(CGRectGetMidX(r) - w / 2), round(CGRectGetMidY(r) - h / 2), round(w), h));
        }
        for (UIView *v in c.subviews) if ([v.accessibilityIdentifier hasPrefix:@"txt"] && [[v.accessibilityIdentifier substringFromIndex:3] intValue] >= i) v.hidden = YES;
        // Under Apple's text buttons (they stay Apple's own, just on glass).
        if (tb.subviews.firstObject != c) { [c removeFromSuperview]; [tb insertSubview:c atIndex:0]; }
        UIView *bg = nil;
        for (UIView *s in tb.subviews) if ([NSStringFromClass([s class]) containsString:@"Background"]) bg = s;
        if (bg) [tb insertSubview:c aboveSubview:bg];
        SetFrame(c, tb.bounds);
        gBottomDebug = [NSString stringWithFormat:@"text mode: %lu buttons", (unsigned long)textViews.count];
        // 3.1: a video in Recently Deleted gets the glass player too
        gItems = found;
        if (found[@"play"]) {
            LayoutVideo(tb, c, tb.bounds.size.width);
            BOOL vid = NO; for (UIView *v in c.subviews) if ([v.accessibilityIdentifier isEqualToString:@"video"] && !v.hidden) vid = YES;
            for (NSString *k in @[@"play", @"mute"]) { UIView *av = KV(((PGBox *)found[k]).obj, @"view"); if (av) { if (vid) Mask(av); else Unmask(av); } }
            if (vid && c.superview == tb) [tb bringSubviewToFront:c];
        }
        StartLink();
        return;
    }
    gTextMode = NO;
    for (UIView *v in c.subviews) if ([v.accessibilityIdentifier hasPrefix:@"txt"]) v.hidden = YES;
    // Selecting in the grid: share, "N Photos Selected", trash. The photo
    // viewer always has the thumbnail strip somewhere in its window; the grid never does.
    BOOL wasSelect = gWasSelect;
    BOOL viewerHere = HasScrubber(tb.window);
    UILabel *countLabel = nil;
    {
        NSMutableArray *stack = [NSMutableArray arrayWithArray:tb.subviews];
        int guard = 0;
        while (stack.count && guard++ < 400) {
            UIView *v = stack.lastObject; [stack removeLastObject];
            if (v.tag == BOTTOM_TAG) continue;
            if ([v isKindOfClass:[UILabel class]] && ((UILabel *)v).text.length) {
                NSString *s = ((UILabel *)v).text;
                if ([s rangeOfString:@"elect"].location != NSNotFound || [s rangeOfCharacterFromSet:NSCharacterSet.decimalDigitCharacterSet].location != NSNotFound) { countLabel = (UILabel *)v; break; }
            }
            [stack addObjectsFromArray:v.subviews];
        }
    }
    BOOL selectLabel = countLabel && [countLabel.text rangeOfString:@"elect"].location != NSNotFound;
    if (gEnabled && !viewerHere && selectLabel && found[@"share"] && found[@"trash"]) {
        c = EnsureContainer(tb);
        gToolbar = tb;
        gItems = found;
        UIBarButtonItem *shareIt = ((PGBox *)found[@"share"]).obj, *trashIt = ((PGBox *)found[@"trash"]).obj;
        // Where Apple's row sits: read once when Select opens, then locked.
        // A fixed spot on screen (just above the home bar), whatever Apple does with the toolbar.
        UIWindow *win = tb.window;
        CGFloat screenY = win ? win.bounds.size.height - win.safeAreaInsets.bottom - 23 : 0;
        CGFloat lockedCY = win ? round([tb convertPoint:CGPointMake(0, screenY) fromView:nil].y) : 25;
        // All of Apple's buttons are hidden (and untouchable); ours press them.
        for (UIBarButtonItem *it in tb.items) {
            UIView *v = KV(it, @"view");
            if (!v) continue;
            Mask(v);
            if (v.userInteractionEnabled) { v.userInteractionEnabled = NO; objc_setAssociatedObject(v, kStyled, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC); }
            if (objc_getAssociatedObject(v, kShift)) { v.transform = CGAffineTransformIdentity; objc_setAssociatedObject(v, kShift, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC); }
        }
        for (UIView *v in c.subviews) v.hidden = ![v.accessibilityIdentifier hasPrefix:@"sel"];
        if (tb.subviews.lastObject != c) [tb bringSubviewToFront:c];
        SetFrame(c, tb.bounds);
        CGFloat W = c.bounds.size.width, D = 51, margin = 31, cy = lockedCY;
        CGRect rs = CGRectMake(margin, cy - D / 2, D, D), rt = CGRectMake(W - margin - D, cy - D / 2, D, D);
        CGRect rm = CGRectZero;
        PGGlass *gs = GlassIn(c, @"sel_share"), *gt = GlassIn(c, @"sel_trash"), *gc = GlassIn(c, @"sel_mid");
        gs.hidden = gt.hidden = gc.hidden = NO;
        // Our share / trash buttons on the circles.
        PGButton *bs = nil, *bt = nil;
        for (UIView *v in c.subviews) if ([v isKindOfClass:[PGButton class]]) {
            if ([v.accessibilityIdentifier isEqualToString:@"sel_b_share"]) bs = (PGButton *)v;
            if ([v.accessibilityIdentifier isEqualToString:@"sel_b_trash"]) bt = (PGButton *)v;
        }
        for (NSString *k in @[@"share", @"trash"]) {
            PGButton *b = [k isEqualToString:@"share"] ? bs : bt;
            if (!b) {
                b = [PGButton buttonWithType:UIButtonTypeSystem];
                b.kind = k;
                b.accessibilityIdentifier = [@"sel_b_" stringByAppendingString:k];
                b.tintColor = GIcon();
                [b setImage:Sym([k isEqualToString:@"share"] ? @"square.and.arrow.up" : @"trash", 19) forState:UIControlStateNormal];
                [b addTarget:[PGTarget shared] action:@selector(tap:) forControlEvents:UIControlEventTouchUpInside];
                [c addSubview:b];
                if ([k isEqualToString:@"share"]) bs = b; else bt = b;
            }
            b.hidden = NO;
            UIBarButtonItem *it = [k isEqualToString:@"share"] ? shareIt : trashIt;
            BOOL on = it.enabled;
            b.userInteractionEnabled = on;
            CGFloat a = on ? 1 : 0.4;
            if (fabs(b.alpha - a) > 0.01 && ![b.layer animationKeys].count) b.alpha = a;
        }
        bs.jelly = gs; bt.jelly = gt;
        [c bringSubviewToFront:bs]; [c bringSubviewToFront:bt];
        // "5 Selected" in the middle.
        NSString *text = @"Select Items";
        if (countLabel) {
            NSScanner *sc = [NSScanner scannerWithString:countLabel.text];
            [sc scanUpToCharactersFromSet:NSCharacterSet.decimalDigitCharacterSet intoString:nil];
            NSInteger n = 0;
            if ([sc scanInteger:&n]) text = [NSString stringWithFormat:@"%ld Selected", (long)n];
            else text = countLabel.text;
        }
        UILabel *sl = nil;
        for (UIView *v in c.subviews) if ([v isKindOfClass:[UILabel class]] && [v.accessibilityIdentifier isEqualToString:@"sel_text"]) sl = (UILabel *)v;
        if (!sl) {
            sl = [UILabel new];
            sl.accessibilityIdentifier = @"sel_text";
            sl.font = [UIFont systemFontOfSize:17 weight:UIFontWeightSemibold];
            sl.textColor = GIcon();
            sl.textAlignment = NSTextAlignmentCenter;
            sl.adjustsFontSizeToFitWidth = YES;
            sl.minimumScaleFactor = 0.7;
            sl.userInteractionEnabled = NO;
            [c addSubview:sl];
        }
        sl.hidden = NO;
        BOOL textChanged = ![sl.text isEqualToString:text];
        if (textChanged) sl.text = text;
        {
            CGFloat tw = [sl.text sizeWithAttributes:@{NSFontAttributeName: sl.font}].width;
            CGFloat mw = MIN(W - 2 * (margin + D + 12), MAX(110, ceil(tw) + 30));
            rm = CGRectMake(round((W - mw) / 2), cy - D / 2, round(mw), D);
        }
        if (!wasSelect) {
            // Liquid split: the circles (with their icons) start inside the pill and bulge out.
            gc.frame = rm; sl.frame = CGRectInset(rm, 12, 0);
            CGRect s0 = CGRectMake(CGRectGetMinX(rm) + 6, rm.origin.y, D, D), t0 = CGRectMake(CGRectGetMaxX(rm) - 6 - D, rm.origin.y, D, D);
            gs.transform = gt.transform = CGAffineTransformIdentity;
            gs.frame = s0; gt.frame = t0; bs.frame = s0; bt.frame = t0;
            gs.transform = gt.transform = CGAffineTransformMakeScale(0.7, 0.7);
            gs.alpha = gt.alpha = 0.4; sl.alpha = 0;
            [UIView animateWithDuration:0.75 delay:0 usingSpringWithDamping:0.58 initialSpringVelocity:0.9
                                options:UIViewAnimationOptionAllowUserInteraction animations:^{
                gs.transform = gt.transform = CGAffineTransformIdentity;
                gs.frame = rs; gt.frame = rt; bs.frame = rs; bt.frame = rt;
                gs.alpha = gt.alpha = 1;
            } completion:nil];
            [UIView animateWithDuration:0.25 delay:0.12 options:UIViewAnimationOptionAllowUserInteraction animations:^{ sl.alpha = 1; } completion:nil];
            CAKeyframeAnimation *sq = [CAKeyframeAnimation animationWithKeyPath:@"transform.scale.x"];
            sq.values = @[@1.12, @0.9, @1.04, @0.99, @1]; sq.keyTimes = @[@0, @0.25, @0.55, @0.8, @1]; sq.duration = 0.7;
            CAKeyframeAnimation *sqy = [CAKeyframeAnimation animationWithKeyPath:@"transform.scale.y"];
            sqy.values = @[@0.9, @1.08, @0.97, @1.01, @1]; sqy.keyTimes = sq.keyTimes; sqy.duration = 0.7;
            [gc.layer addAnimation:sq forKey:@"sx"]; [gc.layer addAnimation:sqy forKey:@"sy"];
        } else {
            if (!gs.layer.animationKeys.count && CGAffineTransformIsIdentity(gs.transform)) { SetFrame(gs, rs); SetFrame(bs, rs); }
            if (!gt.layer.animationKeys.count && CGAffineTransformIsIdentity(gt.transform)) { SetFrame(gt, rt); SetFrame(bt, rt); }
            if (textChanged && !CGRectEqualToRect(gc.frame, rm)) {
                // The pill grows or shrinks smoothly as the count changes.
                [UIView animateWithDuration:0.45 delay:0 usingSpringWithDamping:0.7 initialSpringVelocity:0.5 options:UIViewAnimationOptionAllowUserInteraction | UIViewAnimationOptionBeginFromCurrentState animations:^{
                    gc.frame = rm; [gc layoutIfNeeded]; sl.frame = CGRectInset(rm, 12, 0);
                } completion:nil];
            } else if (!gc.layer.animationKeys.count) { SetFrame(gc, rm); SetFrame(sl, CGRectInset(rm, 12, 0)); }
        }
        gWasSelect = YES;
        gBottomDebug = [NSString stringWithFormat:@"select mode: %@", countLabel.text ?: @"(no label)"];
        return;
    }
    gWasSelect = NO;
    for (UIView *v in c.subviews) if ([v.accessibilityIdentifier hasPrefix:@"sel"]) v.hidden = YES;
    if (countLabel) Unmask(countLabel);
    for (UIBarButtonItem *it in tb.items) {
        UIView *v = KV(it, @"view");
        if (objc_getAssociatedObject(v, kShift)) { v.transform = CGAffineTransformIdentity; objc_setAssociatedObject(v, kShift, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC); }
        if (objc_getAssociatedObject(v, kStyled)) { v.userInteractionEnabled = YES; objc_setAssociatedObject(v, kStyled, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC); }
    }
    // Only the photo/video viewer toolbar: it has both share and trash.
    BOOL msgViewer = gInMessages && found[@"share"] && (found[@"play"] || FindFilmstrip(tb.window, 0));
    if ((!found[@"share"] || !found[@"trash"]) && !msgViewer) { c.hidden = YES; for (UIBarButtonItem *it in tb.items) Unmask(KV(it, @"view")); gBottomDebug = [NSString stringWithFormat:@"not viewer: %@", [kinds componentsJoinedByString:@","]]; return; }
    gItems = found;
    gToolbar = tb;
    gBottomDebug = [kinds componentsJoinedByString:@","];

    if (!c) {
        c = [PGPass new];
        c.tag = BOTTOM_TAG;
        [tb addSubview:c];
        // Toolbar background: clear, so the glass floats over the photo.
        __weak UIToolbar *wt = tb;
        dispatch_async(dispatch_get_main_queue(), ^{
            UIToolbar *t = wt;
            if (!t || objc_getAssociatedObject(t, kStyled)) return;
            objc_setAssociatedObject(t, kStyled, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            UIToolbarAppearance *a = [UIToolbarAppearance new];
            [a configureWithTransparentBackground];
            t.standardAppearance = a; t.compactAppearance = a; t.scrollEdgeAppearance = a; t.compactScrollEdgeAppearance = a;
        });
    }
    c.hidden = NO;
    for (UIView *v in c.subviews) if (![v.accessibilityIdentifier hasPrefix:@"txt"] && ![v.accessibilityIdentifier hasPrefix:@"sel"]) { if ([v isKindOfClass:[PGButton class]] || [v isKindOfClass:[PGGlass class]]) v.hidden = NO; }
    if (tb.clipsToBounds) tb.clipsToBounds = NO;
    [tb bringSubviewToFront:c];
    SetFrame(c, tb.bounds);
    for (UIBarButtonItem *it in tb.items) Mask(KV(it, @"view"));

    // Row geometry: centered on Apple's own button row.
    CGFloat W = tb.bounds.size.width, D = 48, cy = 0; int cnt = 0;   // 3.6: iOS 26 sizes
    for (UIBarButtonItem *it in tb.items) { UIView *v = KV(it, @"view"); if (v.window) { cy += CGRectGetMidY([v convertRect:v.bounds toView:tb]); cnt++; } }
    cy = cnt ? round(cy / cnt) : 25;
    CGFloat sideX = 22;

    PGGlass *gl = GlassIn(c, @"share"), *gm = GlassIn(c, @"mid"), *gr = GlassIn(c, @"trash");
    SetFrame(gl, CGRectMake(sideX, cy - D / 2, D, D));
    SetFrame(gr, CGRectMake(W - sideX - D, cy - D / 2, D, D));
    CGFloat mw = 168;
    SetFrame(gm, CGRectMake(round((W - mw) / 2), cy - D / 2, mw, D));

    PGButton *bShare = ButtonIn(c, @"share"), *bTrash = ButtonIn(c, @"trash");
    PGButton *bHeart = ButtonIn(c, @"heart"), *bInfo = ButtonIn(c, @"info"), *bEdit = ButtonIn(c, @"edit");
    SetSym(bShare, @"square.and.arrow.up", 19);
    SetSym(bTrash, @"trash", 19);
    BOOL fav = [ItemSymbolText(AppleItem(@"heart")) containsString:@"heart.fill"];
    SetSym(bHeart, fav ? @"heart.fill" : @"heart", 17);
    bHeart.tintColor = GIcon();
    SetSym(bInfo, @"info.circle", 18);
    SetSym(bEdit, @"slider.horizontal.3", 17);
    bInfo.hidden = !AppleItem(@"info");
    bHeart.hidden = !AppleItem(@"heart");
    SetFrame(bShare, gl.frame); SetFrame(bTrash, gr.frame);
    gr.hidden = bTrash.hidden = !AppleItem(@"trash");
    bShare.jelly = gl; bTrash.jelly = gr;
    bHeart.capsule = bInfo.capsule = bEdit.capsule = gm;
    CGFloat third = mw / 3;
    SetFrame(bHeart, CGRectMake(gm.frame.origin.x, gm.frame.origin.y, third, D));
    SetFrame(bInfo, CGRectMake(gm.frame.origin.x + third, gm.frame.origin.y, third, D));
    SetFrame(bEdit, CGRectMake(gm.frame.origin.x + third * 2, gm.frame.origin.y, third, D));

    LayoutVideo(tb, c, W);
}

#pragma mark - bar backgrounds

static NSString *gBgDebug = @"-";
static BOOL IsBg(UIView *v) {
    if ([v isKindOfClass:[UIVisualEffectView class]]) return YES;
    NSString *n = NSStringFromClass([v class]);
    if ([n containsString:@"Background"] || [n containsString:@"Backdrop"] || [n containsString:@"Blur"] || [n containsString:@"Material"]) return YES;
    // A plain colored strip with nothing inside.
    if ([v class] == [UIView class] && !v.subviews.count && v.backgroundColor) {
        CGFloat a = 0; [v.backgroundColor getWhite:NULL alpha:&a];
        return a > 0.3;
    }
    return NO;
}
// The gray top and bottom bars (and the strip behind the thumbnails).
static void HideBarBackgrounds(UIWindow *w, CGFloat topBand, CGFloat bottomBand) {
    if (!w) return;
    CGFloat H = w.bounds.size.height, W = w.bounds.size.width;
    NSMutableArray *stack = [NSMutableArray arrayWithObject:w];
    NSMutableArray *dbg = [NSMutableArray array];
    int guard = 0;
    while (stack.count && guard++ < 6000) {
        UIView *v = stack.lastObject; [stack removeLastObject];
        if (v.tag == BOTTOM_TAG || v.tag == TOP_TAG || v.tag == DEBUG_TAG || [v isKindOfClass:[PGGlass class]]) continue;
        if (v != w && IsBg(v) && !v.hidden) {
            CGRect f = [v convertRect:v.bounds toView:nil];
            BOOL wide = f.size.width >= W * 0.9 && f.size.height < 300;
            BOOL inTop = f.origin.y <= 2 && CGRectGetMaxY(f) <= topBand + 12;
            BOOL inBottom = CGRectGetMaxY(f) >= H - 2 && f.origin.y >= bottomBand - 12;
            BOOL inStrip = f.origin.y >= bottomBand - 12 && f.size.height < 140;   // behind the thumbnails
            if (wide && (inTop || inBottom || inStrip)) {
                Mask(v);
                if (dbg.count < 4) [dbg addObject:[NSString stringWithFormat:@"%@ %.0f@%.0f", NSStringFromClass([v class]), f.size.height, f.origin.y]];
                continue;
            }
        }
        [stack addObjectsFromArray:v.subviews];
    }
    gBgDebug = dbg.count ? [dbg componentsJoinedByString:@", "] : @"none";
}

#pragma mark - thumbnail strip

static NSString *gFilmDebug = @"-";
// iOS 26 thumbnails: rounded corners; the white playhead line goes away.
static void StyleFilmstrip(UIWindow *w) {
    UIView *film = FindFilmstrip(w, 0);
    if (!film) { gFilmDebug = @"no strip"; return; }
    NSMutableDictionary *counts = [NSMutableDictionary dictionary];
    NSMutableArray *stack = [NSMutableArray arrayWithObject:film];
    int guard = 0;
    CGFloat H = film.bounds.size.height;
    while (stack.count && guard++ < 1500) {
        UIView *v = stack.lastObject; [stack removeLastObject];
        NSString *n = NSStringFromClass([v class]);
        counts[n] = @([counts[n] intValue] + 1);
        CGSize z = v.bounds.size;
        if ([n containsString:@"Playhead"]) { Mask(v); continue; }
        if (([v isKindOfClass:[UIImageView class]] || [n containsString:@"FilmstripWrapper"]) && z.height >= H * 0.5 && z.width >= 8) {
            if (v.layer.cornerRadius != 6) { v.layer.cornerRadius = 6; if (@available(iOS 13.0, *)) v.layer.cornerCurve = kCACornerCurveContinuous; }
            if (!v.layer.masksToBounds) v.layer.masksToBounds = YES;
        }
        if ([v isKindOfClass:[UICollectionViewCell class]]) {
            UIView *cv = ((UICollectionViewCell *)v).contentView;
            if (v.layer.cornerRadius != 7) { v.layer.cornerRadius = 7; if (@available(iOS 13.0, *)) v.layer.cornerCurve = kCACornerCurveContinuous; }
            if (!v.layer.masksToBounds) v.layer.masksToBounds = YES;
            (void)cv;
        }
        // The thin white playhead line (tall and only a few points wide).
        if (z.width <= 5 && z.height >= H * 0.6 && v != film && ![v isKindOfClass:[UIScrollView class]]) Mask(v);
        [stack addObjectsFromArray:v.subviews];
    }
    NSMutableArray *parts = [NSMutableArray array];
    for (NSString *k in counts) if (parts.count < 10) [parts addObject:[NSString stringWithFormat:@"%@x%@", k, counts[k]]];
    NSMutableArray *ms = [NSMutableArray array];
    for (Class c = [film class]; c && c != [UIView class] && ms.count < 8; c = class_getSuperclass(c)) {
        unsigned int cnt = 0; Method *m = class_copyMethodList(c, &cnt);
        for (unsigned int i = 0; i < cnt && ms.count < 8; i++) {
            NSString *s = NSStringFromSelector(method_getName(m[i]));
            if ([s rangeOfString:@"xpand" options:0].location != NSNotFound || [s rangeOfString:@"video" options:NSCaseInsensitiveSearch].location != NSNotFound) [ms addObject:s];
        }
        free(m);
    }
    gFilmDebug = [NSString stringWithFormat:@"%@ | %@ | %@", NSStringFromClass([film class]), [parts componentsJoinedByString:@" "], [ms componentsJoinedByString:@" "]];
}

#pragma mark - top bar

static UIView *FindBackButton(UINavigationBar *nb) {
    // The back button: a "BackButton" view, or else the left-most bar button control.
    NSMutableArray *stack = [NSMutableArray arrayWithArray:nb.subviews];
    UIView *best = nil; int guard = 0;
    while (stack.count && guard++ < 400) {
        UIView *v = stack.firstObject; [stack removeObjectAtIndex:0];
        if (v.tag == TOP_TAG || v.hidden || v.alpha < 0.01) continue;
        NSString *n = NSStringFromClass([v class]);
        if ([n containsString:@"BackButton"] && v.bounds.size.width > 4) return v;
        CGRect f = [v convertRect:v.bounds toView:nb];
        if (([n containsString:@"ButtonBarButton"] || [v isKindOfClass:[UIControl class]]) && CGRectGetMidX(f) < 90 && f.size.width > 10 && f.size.width < 140) {
            if (!best || f.size.width > best.bounds.size.width) best = v;
            continue;
        }
        [stack addObjectsFromArray:v.subviews];
    }
    return best;
}

static UIView *GlyphIn(UIView *v, int d) {
    for (UIView *s in v.subviews) {
        if (s.hidden || s.alpha < 0.01 || s.bounds.size.width < 2) continue;
        if ([s isKindOfClass:[UIImageView class]] && ((UIImageView *)s).image) return s;
        if ([s isKindOfClass:[UILabel class]] && ((UILabel *)s).text.length) return s;
        if (d < 5) { UIView *g = GlyphIn(s, d + 1); if (g) return g; }
    }
    return nil;
}

static void LayoutTop(UINavigationBar *nb) {
    UIView *c = [nb viewWithTag:TOP_TAG];
    if (c.superview != nb) c = nil;
    if (gInMessages && !InPhotosViewer(nb)) { if (c) c.hidden = YES; return; }
    UINavigationItem *top = nb.topItem;
    UIBarButtonItem *edit = nil, *more = nil;
    for (UIBarButtonItem *it in top.rightBarButtonItems) {
        NSNumber *sys = nil;
        @try { sys = [it valueForKey:@"systemItem"]; } @catch (__unused id e) {}
        BOOL isEdit = [it.title isEqualToString:@"Edit"] || [it.title isEqualToString:@"Done"] || ([sys isKindOfClass:[NSNumber class]] && sys.integerValue == UIBarButtonSystemItemEdit);
        NSString *k = isEdit ? @"edit" : ItemKind(it);
        if ([k isEqualToString:@"edit"]) edit = it;
        else if ([k isEqualToString:@"more"]) more = it;
    }
    // Any text-only right button that isn't "..." is Edit.
    if (!edit) for (UIBarButtonItem *it in top.rightBarButtonItems) if (it != more && !it.image && it.title.length) { edit = it; break; }
    // "..." is whichever right button isn't Edit (its label/icon varies).
    if (!more) for (UIBarButtonItem *it in top.rightBarButtonItems) if (it != edit) { more = it; break; }
    UIView *back = FindBackButton(nb);
    BOOL viewer = (edit || gTextMode || HasScrubber(nb.window)) && gToolbar && gToolbar.window == nb.window && ![gToolbar viewWithTag:BOTTOM_TAG].hidden;
    UIView *editView = KV(edit, @"view");
    if (!gEnabled || !gTopBar || !viewer) {
        if (gTopBar && gEnabled) gTopDebug = [NSString stringWithFormat:@"skip: edit=%d more=%d toolbar=%d rights=%lu", edit != nil, more != nil, gToolbar != nil, (unsigned long)top.rightBarButtonItems.count];
        c.hidden = YES;
        if (editView) { Unmask(editView); editView.userInteractionEnabled = YES; }
        if (back && objc_getAssociatedObject(back, kShift)) { back.transform = CGAffineTransformIdentity; objc_setAssociatedObject(back, kShift, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC); }
        return;
    }
    gEditItem = edit;
    gNavBar = nb;
    if (!c) {
        c = [UIView new];
        c.tag = TOP_TAG;
        c.userInteractionEnabled = NO;
        [nb insertSubview:c atIndex:0];
        __weak UINavigationBar *wn = nb;
        dispatch_async(dispatch_get_main_queue(), ^{
            UINavigationBar *n = wn;
            if (!n || objc_getAssociatedObject(n, kStyled)) return;
            objc_setAssociatedObject(n, kStyled, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            UINavigationBarAppearance *a = [UINavigationBarAppearance new];
            [a configureWithTransparentBackground];
            n.standardAppearance = a; n.compactAppearance = a; n.scrollEdgeAppearance = a;
            if (@available(iOS 15.0, *)) n.compactScrollEdgeAppearance = a;
            n.tintColor = GIcon();
        });
    }
    c.hidden = NO;
    if (nb.clipsToBounds) nb.clipsToBounds = NO;
    // Glass goes just above the bar's background, under Apple's buttons.
    UIView *bg = nil;
    for (UIView *s in nb.subviews) if ([NSStringFromClass([s class]) containsString:@"Background"]) bg = s;
    if (bg && [nb.subviews indexOfObject:c] != [nb.subviews indexOfObject:bg] + 1) [nb insertSubview:c aboveSubview:bg];
    SetFrame(c, nb.bounds);

    // Edit lives in the bottom capsule now.
    if (editView) { Mask(editView); if (editView.userInteractionEnabled) editView.userInteractionEnabled = NO; }

    CGFloat D = 42;
    // Back: move it in from the edge so it sits in its circle.
    PGGlass *gb = GlassIn(c, @"back");
    gb.hidden = !back;
    if (back) {
        UIView *g = GlyphIn(back, 0) ?: back;
        CGRect gr = [g convertRect:g.bounds toView:nb];
        CGFloat curX = CGRectGetMidX(gr) - back.transform.tx;
        CGFloat dx = round((15 + D / 2) - curX);
        if (fabs(back.transform.tx - dx) > 0.5) back.transform = CGAffineTransformMakeTranslation(dx, 0);
        objc_setAssociatedObject(back, kShift, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        SetFrame(gb, CGRectMake(15, round(CGRectGetMidY(gr) - D / 2), D, D));
        AddTopJelly(back, gb);
    }
    // "..." circle.
    UIView *moreView = KV(more, @"view");
    PGGlass *gm = GlassIn(c, @"more");
    gm.hidden = !moreView.window;
    if (moreView.window) {
        UIView *g = GlyphIn(moreView, 0) ?: moreView;
        CGRect r = [g convertRect:g.bounds toView:nb];
        SetFrame(gm, CGRectMake(round(CGRectGetMidX(r) - D / 2), round(CGRectGetMidY(r) - D / 2), D, D));

    }
    // Date capsule behind the title.
    UIView *title = top.titleView;
    if (!title) {
        NSMutableArray *stack = [NSMutableArray arrayWithArray:nb.subviews];
        int guard = 0;
        while (stack.count && guard++ < 300) {
            UIView *v = stack.firstObject; [stack removeObjectAtIndex:0];
            if ([v isKindOfClass:[UILabel class]] && ((UILabel *)v).text.length && fabs(CGRectGetMidX([v convertRect:v.bounds toView:nb]) - nb.bounds.size.width / 2) < 30) { title = v; break; }
            [stack addObjectsFromArray:v.subviews];
        }
    }
    // Set once each (a light/dark colour never compares equal, re-setting it looped layout).
    static char kTinted;
    for (UIView *v in @[back ?: [UIView new], moreView ?: [UIView new], nb]) if (!objc_getAssociatedObject(v, &kTinted)) { objc_setAssociatedObject(v, &kTinted, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC); v.tintColor = GIcon(); }
    PGGlass *gt = GlassIn(c, @"title");
    gt.hidden = !title.window;
    if (title.window) {
        // Fit the widest line of text.
        CGFloat tw = 0; CGRect tr = [title convertRect:title.bounds toView:nb];
        NSMutableArray *labels = [NSMutableArray array];
        if ([title isKindOfClass:[UILabel class]]) [labels addObject:title];
        NSMutableArray *stack = [NSMutableArray arrayWithArray:title.subviews];
        while (stack.count) { UIView *v = stack.lastObject; [stack removeLastObject]; if ([v isKindOfClass:[UILabel class]]) [labels addObject:v]; [stack addObjectsFromArray:v.subviews]; }
        for (UILabel *l in labels) tw = MAX(tw, [l sizeThatFits:CGSizeMake(400, 40)].width);
        CGFloat w = MAX(tw + 64, 150), h = MAX(D, MIN(56, tr.size.height + 12));
        CGRect nf = CGRectMake(round(CGRectGetMidX(tr) - w / 2), round(CGRectGetMidY(tr) - h / 2), round(w), round(h));
        NSMutableString *txt = [NSMutableString string];
        for (UILabel *l in labels) if (l.text) [txt appendString:l.text];
        static NSString *lastTitle;
        if (lastTitle && ![txt isEqualToString:lastTitle] && !CGRectIsEmpty(gt.frame)) {
            // New photo: the capsule morphs to the new width and wobbles like liquid.
            [UIView animateWithDuration:0.6 delay:0 usingSpringWithDamping:0.55 initialSpringVelocity:0.9
                                options:UIViewAnimationOptionAllowUserInteraction | UIViewAnimationOptionBeginFromCurrentState animations:^{
                gt.frame = nf; [gt layoutIfNeeded];
            } completion:nil];
            CAKeyframeAnimation *sx = [CAKeyframeAnimation animationWithKeyPath:@"transform.scale.x"];
            sx.values = @[@1, @1.09, @0.95, @1.025, @1]; sx.keyTimes = @[@0, @0.18, @0.45, @0.72, @1]; sx.duration = 0.62;
            CAKeyframeAnimation *sy = [CAKeyframeAnimation animationWithKeyPath:@"transform.scale.y"];
            sy.values = @[@1, @0.88, @1.06, @0.98, @1]; sy.keyTimes = sx.keyTimes; sy.duration = 0.62;
            for (CAKeyframeAnimation *a in @[sx, sy]) a.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];
            [gt.layer addAnimation:sx forKey:@"wx"]; [gt.layer addAnimation:sy forKey:@"wy"];
            for (UIView *circle in @[GlassIn(c, @"back"), GlassIn(c, @"more")]) {
                CAKeyframeAnimation *s = [CAKeyframeAnimation animationWithKeyPath:@"transform.scale"];
                s.values = @[@1, @0.9, @1.05, @0.99, @1]; s.keyTimes = sx.keyTimes; s.duration = 0.55; s.beginTime = CACurrentMediaTime() + 0.04;
                [circle.layer addAnimation:s forKey:@"w"];
            }
        } else SetFrame(gt, nf);
        lastTitle = [txt copy];
    }
    gTopDebug = [NSString stringWithFormat:@"back=%@ title=%@ more=%d edit=%d", NSStringFromClass([back class]), NSStringFromClass([title class]), moreView != nil, editView != nil];
}

#pragma mark - Years / Months / Days / All Photos bar

static __weak UIView *gSegBar;
static BOOL gSegShown = YES;
static NSString *gSegDebug = @"-";
static NSString *gTabDebug = @"-";
#define SEG_SCALE 0.84

static UILabel *FindLabel(UIView *root, NSString *text, int maxDepth) {
    NSMutableArray *stack = [NSMutableArray arrayWithObject:root];
    int guard = 0;
    while (stack.count && guard++ < 6000) {
        UIView *v = stack.lastObject; [stack removeLastObject];
        if ([v isKindOfClass:[UICollectionViewCell class]]) continue;
        if ([v isKindOfClass:[UILabel class]] && [((UILabel *)v).text isEqualToString:text]) return (UILabel *)v;
        [stack addObjectsFromArray:v.subviews];
    }
    return nil;
}

static CGAffineTransform SegTransform(BOOL shown) {
    // Shrink around the bottom middle so it sits low and compact.
    CGAffineTransform t = CGAffineTransformMakeScale(SEG_SCALE, SEG_SCALE);
    if (!shown) t = CGAffineTransformConcat(CGAffineTransformMakeScale(0.7, 0.7), CGAffineTransformMakeTranslation(0, 110));
    return t;
}

static void SetSegShown(BOOL shown, BOOL animated) {
    UIView *bar = gSegBar;
    if (!bar) return;
    if (shown == gSegShown && animated) return;
    gSegShown = shown;
    void (^a)(void) = ^{ bar.transform = SegTransform(shown); bar.alpha = shown ? 1 : 0; };
    if (!animated) { a(); return; }
    if (shown)   // liquid bounce back in
        [UIView animateWithDuration:0.7 delay:0 usingSpringWithDamping:0.55 initialSpringVelocity:0.9
                            options:UIViewAnimationOptionAllowUserInteraction | UIViewAnimationOptionBeginFromCurrentState animations:a completion:nil];
    else
        [UIView animateWithDuration:0.32 delay:0 options:UIViewAnimationOptionAllowUserInteraction | UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionCurveEaseIn animations:a completion:nil];
}

static void StyleSegBar(UIView *bar);
static void StyleSegments(UIWindow *w) {
    if (!w || !gEnabled || HasScrubber(w)) return;
    UIView *bar = gSegBar;
    static CFTimeInterval lastSearch;
    if ((!bar || bar.window != w) && CACurrentMediaTime() - lastSearch > 1.0) {
        lastSearch = CACurrentMediaTime();
        UILabel *years = FindLabel(w, @"Years", 0);
        bar = nil;
        for (UIView *p = years.superview; p && p != w; p = p.superview) {
            if (FindLabel(p, @"All Photos", 0)) { bar = p; break; }
        }
        gSegBar = bar;
        if (bar) { gSegShown = YES; bar.transform = SegTransform(YES); }
        gSegDebug = bar ? [NSString stringWithFormat:@"%@ %.0fx%.0f", NSStringFromClass([bar class]), bar.bounds.size.width, bar.bounds.size.height] : @"not found";
    }
    if (!bar) return;
    StyleSegBar(bar);
}

// The dark capsule Apple draws behind the bar lives next to it, not inside it.
static void HideSegBackdrop(UIView *bar) {
    CGRect bf = [bar convertRect:bar.bounds toView:nil];
    UIView *child = bar;
    int up = 0;
    for (UIView *p = bar.superview; p && up < 3; child = p, p = p.superview, up++) {
        for (UIView *s in p.subviews) {
            if (s == child || [bar isDescendantOfView:s]) continue;
            CGRect f = [s convertRect:s.bounds toView:nil];
            BOOL near = fabs(CGRectGetMidY(f) - CGRectGetMidY(bf)) < 30 && f.size.height < bf.size.height * 2.5 && f.size.width >= bf.size.width * 0.8;
            if (!near) continue;
            NSString *n = NSStringFromClass([s class]);
            BOOL bg = [s isKindOfClass:[UIVisualEffectView class]] || [n containsString:@"Background"] || [n containsString:@"Blur"] || [n containsString:@"Material"] || [n containsString:@"Backdrop"] ||
                      (s.backgroundColor && CGColorGetAlpha(s.backgroundColor.CGColor) > 0.05 && s.layer.cornerRadius > 8);
            if (bg) Mask(s);
        }
        // An ancestor drawing the capsule itself.
        CGRect pf = [p convertRect:p.bounds toView:nil];
        if (pf.size.height < bf.size.height * 2.5 && p.layer.cornerRadius > 8 && p.backgroundColor && CGColorGetAlpha(p.backgroundColor.CGColor) > 0.05) p.backgroundColor = UIColor.clearColor;
    }
}

@interface PGSegDrop : NSObject <UIGestureRecognizerDelegate>
+ (instancetype)shared;
@end
static CGPoint gSegLastTap;
static BOOL gSegHasLast;
@implementation PGSegDrop
+ (instancetype)shared { static PGSegDrop *t; static dispatch_once_t o; dispatch_once(&o, ^{ t = [PGSegDrop new]; }); return t; }
- (BOOL)gestureRecognizer:(UIGestureRecognizer *)a shouldRecognizeSimultaneouslyWithGestureRecognizer:(UIGestureRecognizer *)b { return YES; }
- (void)tap:(UITapGestureRecognizer *)g {
    UIView *bar = g.view;
    if (!gEnabled || !bar.window) return;
    // The label under the finger: the drop lands on it.
    CGPoint p = [g locationInView:bar];
    UILabel *best = nil; CGFloat bd = 1e9;
    NSMutableArray *st = [NSMutableArray arrayWithObject:bar];
    while (st.count) {
        UIView *v = st.lastObject; [st removeLastObject];
        if ([v isKindOfClass:[UILabel class]] && ((UILabel *)v).text.length) {
            CGPoint c = [v convertPoint:CGPointMake(v.bounds.size.width / 2, v.bounds.size.height / 2) toView:bar];
            if (fabs(c.x - p.x) < bd) { bd = fabs(c.x - p.x); best = (UILabel *)v; }
        }
        [st addObjectsFromArray:v.subviews];
    }
    if (!best) return;
    CGPoint to = [best convertPoint:CGPointMake(best.bounds.size.width / 2, best.bounds.size.height / 2) toView:bar];
    CGFloat H = bar.bounds.size.height - 8, W = MAX(best.bounds.size.width + 26, H * 1.6);
    CGPoint from = gSegHasLast ? gSegLastTap : to;
    gSegLastTap = to; gSegHasLast = YES;
    PGGlass *drop = [[PGGlass alloc] initWithFrame:CGRectMake(from.x - W / 2, to.y - H / 2, W, H)];
    drop.layer.cornerRadius = H / 2; drop.userInteractionEnabled = NO;
    [drop layoutSubviews];
    [bar addSubview:drop];
    CGFloat dist = fabs(to.x - from.x);
    // Stretch along the way, round off on arrival, then melt into the pill.
    [UIView animateKeyframesWithDuration:0.36 delay:0 options:UIViewKeyframeAnimationOptionCalculationModeCubic animations:^{
        [UIView addKeyframeWithRelativeStartTime:0 relativeDuration:0.45 animations:^{
            drop.frame = CGRectMake((from.x + to.x) / 2 - (W + dist * 0.5) / 2, to.y - H * 0.42, W + dist * 0.5, H * 0.84); [drop layoutIfNeeded];
        }];
        [UIView addKeyframeWithRelativeStartTime:0.45 relativeDuration:0.55 animations:^{
            drop.frame = CGRectMake(to.x - W / 2, to.y - H / 2, W, H); [drop layoutIfNeeded];
        }];
    } completion:^(BOOL d) {
        [UIView animateWithDuration:0.18 animations:^{ drop.alpha = 0; } completion:^(BOOL f) { [drop removeFromSuperview]; }];
    }];
    // The whole bar gives a little jelly squish.
    CAKeyframeAnimation *sx = [CAKeyframeAnimation animationWithKeyPath:@"transform.scale.x"];
    sx.values = @[@1, @1.04, @0.985, @1.01, @1]; sx.keyTimes = @[@0, @0.25, @0.55, @0.8, @1]; sx.duration = 0.5; sx.additive = NO;
    CAKeyframeAnimation *sy = [CAKeyframeAnimation animationWithKeyPath:@"transform.scale.y"];
    sy.values = @[@1, @0.92, @1.04, @0.99, @1]; sy.keyTimes = sx.keyTimes; sy.duration = 0.5;
    // Applied to the glass, not the bar (the bar's own transform keeps it small).
    for (UIView *s in bar.subviews) if ([s isKindOfClass:[PGGlass class]] && s != drop) { [s.layer addAnimation:sx forKey:@"jx"]; [s.layer addAnimation:sy forKey:@"jy"]; }
}
@end
static BOOL TabOwnsSeg(void);
static void StyleSegBar(UIView *bar) {
    if (!gEnabled) return;
    if (TabOwnsSeg() && [bar isKindOfClass:[UISegmentedControl class]]) {
        // 3.6: Years / Months / All live in the tab bar now: Apple's (and anything drawn on it) stays out of sight
        if (gSegBar != bar) gSegBar = bar;
        Mask(bar); HideSegBackdrop(bar);
        if (bar.userInteractionEnabled) bar.userInteractionEnabled = NO;
        // 3.6.1: Liquid Glass's own glass for it (a sibling, not inside it) was left as an empty pill
        {
            CGRect bf = CGRectInset([bar convertRect:bar.bounds toView:nil], -12, -12);
            UIView *root = bar; for (int i = 0; i < 3 && root.superview && root.superview != bar.window; i++) root = root.superview;
            NSMutableArray *q = [NSMutableArray arrayWithObject:root]; int n = 0;
            while (q.count && n++ < 400) { UIView *v = q.firstObject; [q removeObjectAtIndex:0];
                if (v == bar) continue;
                if (LGIsTheirs(v) || [NSStringFromClass(v.class) hasPrefix:@"LG"]) {
                    CGRect r = [v convertRect:v.bounds toView:nil];
                    if (![v.accessibilityIdentifier isEqualToString:@"nano.glass"] && CGRectContainsPoint(bf, CGPointMake(CGRectGetMidX(r), CGRectGetMidY(r)))) { Mask(v); continue; }
                }
                [q addObjectsFromArray:v.subviews]; }
        }
        for (UIView *s in bar.subviews) if ([s isKindOfClass:[PGGlass class]]) s.hidden = YES;
        return;
    }
    if (LGPresentNya() && !LGPresentLA()) {
        // 3.7: with Liquid Glass it's their glass on Apple's own bar (ours on top made two)
        for (UIView *s in bar.subviews) if ([s isKindOfClass:[PGGlass class]]) s.hidden = YES;
        Unmask(bar); if (!bar.userInteractionEnabled) bar.userInteractionEnabled = YES;
        if (gSegBar != bar) gSegBar = bar;
        return;
    }
    static char kDropTap;
    if (!objc_getAssociatedObject(bar, &kDropTap)) {
        objc_setAssociatedObject(bar, &kDropTap, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        UITapGestureRecognizer *tg = [[UITapGestureRecognizer alloc] initWithTarget:[PGSegDrop shared] action:@selector(tap:)];
        tg.cancelsTouchesInView = NO; tg.delaysTouchesBegan = NO; tg.delaysTouchesEnded = NO;
        tg.delegate = [PGSegDrop shared];
        [bar addGestureRecognizer:tg];
    }
    if (gSegBar != bar) { gSegBar = bar; gSegShown = YES; }
    HideSegBackdrop(bar);
    // Liquid glass instead of Apple's dark capsule (the selected-segment pill stays).
    CGSize S = bar.bounds.size;
    PGGlass *g = nil;
    for (UIView *s in bar.subviews) if ([s isKindOfClass:[PGGlass class]]) g = (PGGlass *)s;
    for (UIView *s in bar.subviews) {
        if (s == g) continue;
        BOOL full = s.bounds.size.width >= S.width * 0.9 && s.bounds.size.height >= S.height * 0.8;
        NSString *n = NSStringFromClass([s class]);
        BOOL bg = [s isKindOfClass:[UIVisualEffectView class]] || [n containsString:@"Background"] || [n containsString:@"Blur"] || [n containsString:@"Material"];
        if (full && bg) Mask(s);
    }
    if (bar.backgroundColor && CGColorGetAlpha(bar.backgroundColor.CGColor) > 0.05) bar.backgroundColor = UIColor.clearColor;
    if (!g) { g = [PGGlass new]; [bar insertSubview:g atIndex:0]; }
    SetFrame(g, bar.bounds);
    // Keep our size / hidden state if Apple resets it.
    if (!bar.layer.animationKeys.count && !CGAffineTransformEqualToTransform(bar.transform, SegTransform(gSegShown))) {
        bar.transform = SegTransform(gSegShown);
        bar.alpha = gSegShown ? 1 : 0;
    }
}

#pragma mark - grid top buttons (Select / Cancel / ...)

static const void *kOvlKind = &kOvlKind;
#define OVL_SHIFT 16
// Restyle one of Photos' grid buttons (Select / Cancel / ...) from the inside.
// Apple's own pieces stay where they are, only hidden (empty mask); the glass,
// text, X and dots are ours. Nothing of Apple's is moved, scaled or replaced.
static void StyleOverlayButton(UIView *b) {
    PGGlass *g = nil; UIImageView *x = nil, *d = nil; UILabel *t = nil;
    NSMutableArray *apple = [NSMutableArray array];
    for (UIView *s in b.subviews) {
        if ([s isKindOfClass:[PGGlass class]]) g = (PGGlass *)s;
        else if ([s.accessibilityIdentifier isEqualToString:@"ovl_x"]) x = (UIImageView *)s;
        else if ([s.accessibilityIdentifier isEqualToString:@"ovl_d"]) d = (UIImageView *)s;
        else if ([s.accessibilityIdentifier isEqualToString:@"ovl_t"]) t = (UILabel *)s;
        else [apple addObject:s];
    }
    // What is this button? Read it from Apple's (hidden) pieces.
    UILabel *label = nil; BOOL dots = NO;
    NSMutableArray *stack = [apple mutableCopy];
    while (stack.count) {
        UIView *v = stack.lastObject; [stack removeLastObject];
        if ([v isKindOfClass:[UILabel class]] && ((UILabel *)v).text.length) {
            // 4.6.4: only a label Apple actually shows (Recently Deleted / Hidden keep a second, invisible button
            // there; it got a pill too, so Select looked doubled)
            BOOL vis = YES;
            for (UIView *p = v; p && p != b; p = p.superview) if (p.hidden || p.alpha < 0.05) { vis = NO; break; }
            if (vis) label = (UILabel *)v;
        }
        else if ([v isKindOfClass:[UIImageView class]] && [((UIImageView *)v).image.description containsString:@"ellipsis"]) dots = YES;
        [stack addObjectsFromArray:v.subviews];
    }
    BOOL on = gEnabled && gTopBar && (label || dots);
    // 4.7.8: in Hidden / Recently Deleted these buttons sit in a real navigation bar, which the Liquid Glass tweak
    // already draws as one glass group: ours on top doubled it, so there they stay Apple's (and theirs)
    for (UIView *p = b.superview; p && on; p = p.superview) if ([p isKindOfClass:[UINavigationBar class]]) on = NO;
    if (!on) {
        for (UIView *s in apple) Unmask(s);
        { NSMutableArray *q = [b.subviews mutableCopy]; int n = 0;   // 4.7.8: Liquid Glass's glass in it back
          while (q.count && n++ < 60) { UIView *v = q.firstObject; [q removeObjectAtIndex:0]; if (LGIsTheirs(v)) { if ([gLGHidden containsObject:v]) LGSetHidden(v, NO); continue; } [q addObjectsFromArray:v.subviews]; } }
        g.hidden = x.hidden = d.hidden = t.hidden = YES;
        return;
    }
    for (UIView *s in apple) Mask(s);
    if (b.backgroundColor && CGColorGetAlpha(b.backgroundColor.CGColor) > 0) b.backgroundColor = UIColor.clearColor;
    if (b.clipsToBounds) b.clipsToBounds = NO;
    if (!g) { g = [PGGlass new]; [b insertSubview:g atIndex:0]; }
    LGCompatRegister(g);   // 4.5.4: Liquid Glass drew its own pill under ours (two pills in albums)
    // 4.7.7: and its glass inside the button itself (Hidden / Recently Deleted's wide Select button got a long pill
    // across to the filter button): the button is drawn by us now
    {
        NSMutableArray *q = [b.subviews mutableCopy]; int n = 0;
        while (q.count && n++ < 60) {
            UIView *v = q.firstObject; [q removeObjectAtIndex:0];
            if (v == g) continue;
            if (LGIsTheirs(v)) { if (!v.hidden) LGSetHidden(v, YES); continue; }
            [q addObjectsFromArray:v.subviews];
        }
    }
    if (!t) {
        t = [UILabel new]; t.accessibilityIdentifier = @"ovl_t";
        t.font = [UIFont systemFontOfSize:18 weight:UIFontWeightSemibold];
        t.textColor = GIcon(); t.textAlignment = NSTextAlignmentCenter; t.userInteractionEnabled = NO;
        [b addSubview:t];
    }
    if (!x) {
        x = [[UIImageView alloc] initWithImage:Sym(@"xmark", 18)]; x.accessibilityIdentifier = @"ovl_x";
        x.tintColor = GIcon(); x.contentMode = UIViewContentModeCenter; x.userInteractionEnabled = NO;
        [b addSubview:x];
    }
    if (!d) {
        d = [[UIImageView alloc] initWithImage:gTab26 ? Sym(@"line.3.horizontal.decrease", 20) : Sym(@"ellipsis", 21)]; d.accessibilityIdentifier = @"ovl_d";
        d.tintColor = GIcon(); d.contentMode = UIViewContentModeCenter; d.userInteractionEnabled = NO;
        [b addSubview:d];
    }
    g.hidden = x.hidden = d.hidden = t.hidden = NO;
    NSString *kind = dots ? @"more" : ([label.text isEqualToString:@"Cancel"] ? @"cancel" : @"text");
    BOOL cancel = [kind isEqualToString:@"cancel"], text = [kind isEqualToString:@"text"];
    if (text && ![t.text isEqualToString:label.text]) t.text = label.text;
    CGSize S = b.bounds.size;
    CGFloat H = 44, cx = S.width / 2 - (dots ? 0 : OVL_SHIFT), cy = S.height / 2;   // Select / X sit a bit left, away from ...
    CGRect nf;
    if (text) {
        CGFloat w = MAX(ceil([t.text sizeWithAttributes:@{NSFontAttributeName: t.font}].width) + 36, 88);
        nf = CGRectMake(round(cx - w / 2), round(cy - H / 2), w, H);
    } else nf = CGRectMake(round(cx - H / 2), round(cy - H / 2), H, H);
    NSString *old = objc_getAssociatedObject(b, kOvlKind);
    objc_setAssociatedObject(b, kOvlKind, kind, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    void (^apply)(void) = ^{
        g.frame = nf; [g layoutIfNeeded];
        t.frame = nf; x.frame = nf; d.frame = nf;
        t.alpha = text ? 1 : 0; x.alpha = cancel ? 1 : 0; d.alpha = dots ? 1 : 0;
    };
    if (old && ![old isEqualToString:kind] && !dots) {
        // Select <-> X: the capsule melts into a circle (and back).
        x.transform = CGAffineTransformMakeScale(cancel ? 0.4 : 1, cancel ? 0.4 : 1);
        [UIView animateWithDuration:0.6 delay:0 usingSpringWithDamping:0.58 initialSpringVelocity:0.8
                            options:UIViewAnimationOptionAllowUserInteraction | UIViewAnimationOptionBeginFromCurrentState animations:^{
            apply();
            x.transform = CGAffineTransformIdentity;
        } completion:nil];
    } else if (!g.layer.animationKeys.count) {
        if (!CGRectEqualToRect(g.frame, nf) || t.alpha != (text ? 1 : 0)) apply();
    }
}

static NSString *gGridDebug = @"-";
static void UpdateDebug(UIWindow *w);
// Debug only for now: what the grid's top-right buttons are made of.
static void StyleGridTop(UIWindow *w) {
    if (!w || !gDebug || HasScrubber(w)) return;
    NSMutableArray *found = [NSMutableArray array];
    NSMutableArray *stack = [NSMutableArray arrayWithObject:w];
    int guard = 0;
    while (stack.count && guard++ < 5000 && found.count < 4) {
        UIView *v = stack.lastObject; [stack removeLastObject];
        if (v.hidden || [v isKindOfClass:[UICollectionViewCell class]]) continue;
        CGRect f = [v convertRect:v.bounds toView:nil];
        if (f.origin.y > w.bounds.size.height * 0.5) continue;
        BOOL hit = NO; NSString *what = @"";
        if (f.origin.y < 160 && [v isKindOfClass:[UILabel class]]) {
            NSString *s = ((UILabel *)v).text;
            if ([s isEqualToString:@"Select"] || [s isEqualToString:@"Cancel"]) { hit = YES; what = s; }
        } else if (f.origin.y < 160 && [v isKindOfClass:[UIImageView class]] && [((UIImageView *)v).image.description containsString:@"ellipsis"]) { hit = YES; what = @"..."; }
        if (hit) {
            NSMutableArray *chain = [NSMutableArray array];
            int d = 0;
            for (UIView *p = v.superview; p && d < 4; p = p.superview, d++) [chain addObject:[NSString stringWithFormat:@"%@%@", NSStringFromClass([p class]), p.alpha < 0.99 ? [NSString stringWithFormat:@"(a%.1f)", p.alpha] : @""]];
            [found addObject:[NSString stringWithFormat:@"%@ %.0f,%.0f: %@", what, f.origin.x, f.origin.y, [chain componentsJoinedByString:@" < "]]];
        }
        [stack addObjectsFromArray:v.subviews];
    }
    gGridDebug = found.count ? [found componentsJoinedByString:@"\n  "] : @"none";
    UpdateDebug(w);
}

#pragma mark - debug

static void UpdateDebug(UIWindow *w) {
    UILabel *l = (UILabel *)[w viewWithTag:DEBUG_TAG];
    if (!gDebug || !w) { [l removeFromSuperview]; return; }
    if (![l isKindOfClass:[UILabel class]]) {
        l = [UILabel new];
        l.tag = DEBUG_TAG;
        l.numberOfLines = 0;
        l.font = [UIFont monospacedSystemFontOfSize:9 weight:UIFontWeightRegular];
        l.textColor = UIColor.whiteColor;
        l.backgroundColor = [UIColor colorWithRed:0.35 green:0 blue:0.35 alpha:0.88];
        l.userInteractionEnabled = NO;
        l.layer.cornerRadius = 8;
        l.clipsToBounds = YES;
        [w addSubview:l];
    }
    NSString *text = [NSString stringWithFormat:@" Photos26 2.1.1 debug\n bottom: %@\n top: %@\n video: %@\n bg: %@\n strip: %@\n grid top: %@\n segments: %@\n tabs: %@ lgc=%d\n last tap: %@", gBottomDebug, gTopDebug, gVideoDebug, gBgDebug, gFilmDebug, gGridDebug, gSegDebug, gTabDebug, gLGCompatOn, gForwardDebug];
    if (![l.text isEqualToString:text]) l.text = text;
    CGFloat width = w.bounds.size.width - 24;
    CGSize sz = [l sizeThatFits:CGSizeMake(width, CGFLOAT_MAX)];
    SetFrame(l, CGRectMake(12, w.bounds.size.height * 0.3, width, sz.height + 6));
    [w bringSubviewToFront:l];
}

#pragma mark - looping

static CFTimeInterval gLastPlayingAt;
static BOOL gLoopBusy;
static void ResumePlay(AVPlayer *p) {
    // Keep Apple's play button in step: press it if Apple thinks it's paused.
    UIBarButtonItem *play = AppleItem(@"play");
    if (play && ![ItemSymbolText(play) containsString:@"pause"]) Forward(play);
    else [p play];
}
static void LoopNow(AVPlayer *p) {
    if (!p || gLoopBusy) return;
    gLoopBusy = YES;
    [p seekToTime:kCMTimeZero toleranceBefore:kCMTimeZero toleranceAfter:kCMTimeZero completionHandler:^(BOOL done) {
        dispatch_async(dispatch_get_main_queue(), ^{
            if (p.rate == 0) ResumePlay(p);
            gLoopBusy = NO;
        });
    }];
}
static void LoopTick(AVPlayer *p) {
    if (!p) return;
    static const void *kLoopSet = &kLoopSet;
    if (!objc_getAssociatedObject(p, kLoopSet)) {
        objc_setAssociatedObject(p, kLoopSet, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        p.actionAtItemEnd = AVPlayerActionAtItemEndNone;   // don't stop at the end
        __weak AVPlayer *wp = p;
        [[NSNotificationCenter defaultCenter] addObserverForName:AVPlayerItemDidPlayToEndTimeNotification object:nil queue:[NSOperationQueue mainQueue] usingBlock:^(NSNotification *n) {
            AVPlayer *pl = wp;
            if (pl && gLoop && gEnabled && n.object == pl.currentItem) LoopNow(pl);
        }];
    }
    CFTimeInterval now = CACurrentMediaTime();
    if (p.rate > 0) gLastPlayingAt = now;
    // Backup: it stopped right at the end just after playing.
    double d = Dur(p), cur = CMTimeGetSeconds(p.currentTime);
    if (p.rate == 0 && d > 0 && cur >= d - 0.2 && now - gLastPlayingAt < 0.8) LoopNow(p);
}

#pragma mark - taps and the per-frame update

// 3.0 (iOS 26): Delete grows out of the trash button as a glass card with Apple's own words and a red
// "Delete Photo" button, instead of the old sheet from the bottom. Tap outside and it shrinks back in.
static CFTimeInterval gTrashAt;
static __weak UIView *gTrashButton;
@interface PGDeleteCard : UIView
+ (BOOL)showFor:(UIAlertController *)a from:(UIView *)btn;
@end
@implementation PGDeleteCard {
    UIAlertController *_alert; UIView *_card, *_content; CGRect _from, _to; BOOL _closing;
}
static void RunAction(UIAlertAction *x) {
    if (!x) return;
    void (^h)(UIAlertAction *) = nil;
    @try { h = [x valueForKey:@"handler"]; } @catch (__unused id e) {}
    if (h) h(x);
}
+ (BOOL)showFor:(UIAlertController *)a from:(UIView *)btn {
    UIWindow *w = btn.window;
    if (!w || !a.actions.count) return NO;
    PGDeleteCard *v = [[PGDeleteCard alloc] initWithFrame:w.bounds];
    v->_alert = a;
    v.backgroundColor = UIColor.clearColor;
    CGRect b = [btn convertRect:btn.bounds toView:w];
    CGFloat d = MIN(b.size.width, b.size.height);
    v->_from = b;   // a circle (trash) or a capsule (Delete / Recover)
    CGFloat W = MIN(w.bounds.size.width - 32, 272), pad = 20;
    // Apple's words: title and message, the way the sheet had them
    NSMutableArray *parts = [NSMutableArray array];
    if (a.title.length) [parts addObject:a.title];
    if (a.message.length) [parts addObject:a.message];
    UILabel *msg = [UILabel new]; msg.numberOfLines = 0;
    msg.text = [parts componentsJoinedByString:@"\n\n"];
    msg.font = [UIFont systemFontOfSize:16 weight:UIFontWeightRegular]; msg.textColor = UIColor.labelColor;
    CGFloat mh = msg.text.length ? ceil([msg sizeThatFits:CGSizeMake(W - pad * 2, CGFLOAT_MAX)].height) : 0;
    NSMutableArray *acts = [NSMutableArray array];
    for (UIAlertAction *x in a.actions) if (x.style != UIAlertActionStyleCancel) [acts addObject:x];
    CGFloat bh = 50, gap = 8;
    CGFloat H = pad + mh + (mh > 0 ? 18 : 0) + acts.count * bh + MAX(0, (CGFloat)acts.count - 1) * gap + 12;
    CGFloat bottom = MIN(w.bounds.size.height - 8, CGRectGetMaxY(b) + 6);
    if (CGRectGetMidX(b) < w.bounds.size.width / 2) {
        CGFloat left = MAX(12, CGRectGetMinX(b) - 6);   // a button on the left: the card opens to the right
        v->_to = CGRectMake(left, bottom - H, W, H);
    } else {
        CGFloat right = MIN(w.bounds.size.width - 12, CGRectGetMaxX(b) + 6);
        v->_to = CGRectMake(right - W, bottom - H, W, H);
    }
    UIView *card = [[UIView alloc] initWithFrame:v->_from];
    card.clipsToBounds = YES; card.layer.cornerRadius = d / 2; card.layer.cornerCurve = kCACornerCurveContinuous;
    card.layer.borderWidth = 0.75; card.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.14].CGColor;
    UIVisualEffectView *glass = [[UIVisualEffectView alloc] initWithEffect:[UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemChromeMaterial]];
    glass.frame = card.bounds; glass.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [card addSubview:glass];
    UIView *content = [[UIView alloc] initWithFrame:CGRectMake(0, 0, W, H)];
    msg.frame = CGRectMake(pad, pad, W - pad * 2, mh); [content addSubview:msg];
    CGFloat y = pad + mh + (mh > 0 ? 18 : 0);
    for (UIAlertAction *x in acts) {
        UIButton *bt = [UIButton buttonWithType:UIButtonTypeSystem];
        [bt setTitle:x.title forState:UIControlStateNormal];
        bt.titleLabel.font = [UIFont systemFontOfSize:17 weight:UIFontWeightMedium];
        [bt setTitleColor:x.style == UIAlertActionStyleDestructive ? [UIColor colorWithRed:1 green:0.27 blue:0.27 alpha:1] : UIColor.labelColor forState:UIControlStateNormal];
        bt.backgroundColor = [UIColor colorWithWhite:0.5 alpha:0.16];
        bt.frame = CGRectMake(10, y, W - 20, bh); bt.layer.cornerRadius = bh / 2; bt.layer.cornerCurve = kCACornerCurveContinuous;
        bt.enabled = x.enabled;
        bt.tag = [a.actions indexOfObject:x];
        [bt addTarget:v action:@selector(pick:) forControlEvents:UIControlEventTouchUpInside];
        [content addSubview:bt];
        y += bh + gap;
    }
    content.alpha = 0; content.transform = CGAffineTransformMakeScale(0.82, 0.82);
    content.center = CGPointMake(b.size.width / 2, b.size.height / 2);
    [card addSubview:content];
    v->_card = card; v->_content = content;
    [v addSubview:card];
    [w addSubview:v];
    [v addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:v action:@selector(outside:)]];
    [[[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleLight] impactOccurred];
    // it grows out of the button like liquid: up and to the left, with a little overshoot
    CGRect to = v->_to;
    [UIView animateWithDuration:0.5 delay:0 usingSpringWithDamping:0.78 initialSpringVelocity:0.4 options:UIViewAnimationOptionAllowUserInteraction animations:^{
        card.frame = to; card.layer.cornerRadius = 30;
        content.center = CGPointMake(to.size.width / 2, to.size.height / 2);
        content.transform = CGAffineTransformIdentity;
    } completion:nil];
    [UIView animateWithDuration:0.18 delay:0.07 options:UIViewAnimationOptionCurveEaseOut animations:^{ content.alpha = 1; } completion:nil];
    return YES;
}
- (UIView *)hitTest:(CGPoint)p withEvent:(UIEvent *)e { return _closing ? nil : [super hitTest:p withEvent:e]; }
- (void)outside:(UITapGestureRecognizer *)g {
    if (CGRectContainsPoint(_card.frame, [g locationInView:self])) return;
    UIAlertAction *cancel = nil;
    for (UIAlertAction *x in _alert.actions) if (x.style == UIAlertActionStyleCancel) cancel = x;
    [self closeThen:^{ RunAction(cancel); }];
}
- (void)pick:(UIButton *)b {
    UIAlertAction *x = b.tag < (NSInteger)_alert.actions.count ? _alert.actions[b.tag] : nil;
    if (x.style == UIAlertActionStyleDestructive) [[[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleMedium] impactOccurred];
    [self closeThen:nil];
    RunAction(x);
}
// back into the button it came from
- (void)closeThen:(void (^)(void))then {
    if (_closing) return;
    _closing = YES;
    UIView *card = _card, *content = _content;
    CALayer *pl = card.layer.presentationLayer; CGRect cur = pl ? pl.frame : card.frame;
    [card.layer removeAllAnimations]; card.frame = cur;
    CGRect from = _from; CGFloat d = MIN(from.size.width, from.size.height);
    [UIView animateWithDuration:0.1 animations:^{ content.alpha = 0; }];
    [UIView animateWithDuration:0.38 delay:0 usingSpringWithDamping:0.9 initialSpringVelocity:0 options:0 animations:^{
        card.frame = from; card.layer.cornerRadius = d / 2;
        content.center = CGPointMake(from.size.width / 2, from.size.height / 2); content.transform = CGAffineTransformMakeScale(0.82, 0.82);
    } completion:^(__unused BOOL f) {
        [UIView animateWithDuration:0.12 animations:^{ self.alpha = 0; } completion:^(__unused BOOL f2) { [self removeFromSuperview]; }];
    }];
    if (then) then();
}
@end

// 2.9 (iOS 26): while the bars are showing, the photo / video sits framed between the top buttons and the
// thumbnails, a little smaller, with round corners. Tap to hide the bars and it grows back to full screen.
static __weak UIView *gBigTiling;
static BOOL gFramed;
static BOOL Shown(UIView *v) {
    for (UIView *p = v; p; p = p.superview) if (p.hidden || p.alpha < 0.5) return NO;
    return v.window != nil;
}
// 3.1: how tall the photo / video on screen really is (window coords): the content tile (the smallest
// big tile under the middle of the screen), narrowed by the video's own picture or the image inside it.
static CGFloat ContentHeight(UIView *tv, UIWindow *w, UIView **outTile) {
    CGPoint mid = CGPointMake(w.bounds.size.width / 2, w.bounds.size.height / 2);
    UIView *tile = nil; CGFloat best = CGFLOAT_MAX;
    NSMutableArray *stack = [NSMutableArray arrayWithArray:tv.subviews]; int guard = 0;
    while (stack.count && guard++ < 400) {
        UIView *v = stack.lastObject; [stack removeLastObject];
        if (v.hidden || v.alpha < 0.05) continue;
        CGRect r = [v convertRect:v.bounds toView:nil];
        if (r.size.height < 120 || r.size.width < 120 || !CGRectContainsPoint(r, mid)) continue;
        CGFloat area = r.size.width * r.size.height;
        if (area < best) { best = area; tile = v; }
        if ([v.superview isEqual:tv] || [v.superview.superview isEqual:tv]) [stack addObjectsFromArray:v.subviews];
    }
    if (outTile) *outTile = tile;
    if (!tile) return 0;
    CGFloat h = [tile convertRect:tile.bounds toView:nil].size.height;
    // a video: the picture inside its player
    NSMutableArray *ls = [NSMutableArray arrayWithObject:tile.layer]; int g2 = 0;
    while (ls.count && g2++ < 300) {
        CALayer *l = ls.lastObject; [ls removeLastObject];
        if ([l isKindOfClass:[AVPlayerLayer class]]) {
            CGRect vr = ((AVPlayerLayer *)l).videoRect;
            if (vr.size.height > 10) h = MIN(h, [l convertRect:vr toLayer:w.layer].size.height);
        } else if (l.contents && l.bounds.size.height > 120 && CFGetTypeID((__bridge CFTypeRef)l.contents) == CGImageGetTypeID()) {
            CGImageRef im = (__bridge CGImageRef)l.contents;
            CGFloat iw = CGImageGetWidth(im), ih = CGImageGetHeight(im);
            if (iw > 0 && ih > 0 && ([l.contentsGravity isEqualToString:kCAGravityResizeAspect])) {
                CGFloat fit = MIN(l.bounds.size.width / iw, l.bounds.size.height / ih) * ih;
                h = MIN(h, [l convertRect:CGRectMake(0, 0, 1, fit) toLayer:w.layer].size.height);
            }
        }
        [ls addObjectsFromArray:l.sublayers ?: @[]];
    }
    for (UIView *iv in tile.subviews) if ([iv isKindOfClass:[UIImageView class]] && ((UIImageView *)iv).image && iv.contentMode == UIViewContentModeScaleAspectFit) {
        CGSize is = ((UIImageView *)iv).image.size;
        if (is.width > 0 && is.height > 0) h = MIN(h, [iv convertRect:CGRectMake(0, 0, 1, MIN(iv.bounds.size.width / is.width, iv.bounds.size.height / is.height) * is.height) toView:nil].size.height);
    }
    return h;
}
static void FramePhoto(UIToolbar *tb, BOOL live) {
    UIView *tv = gBigTiling;
    UIWindow *w = tb.window;
    if (live && w && (!tv || tv.window != w)) {
        // the big photo pager: the widest tiling view, taller than most of the screen
        NSMutableArray *stack = [NSMutableArray arrayWithObject:w]; int guard = 0; tv = nil;
        Class TC = objc_getClass("PUTilingView");
        while (stack.count && guard++ < 2500) {
            UIView *v = stack.lastObject; [stack removeLastObject];
            if (TC && [v isKindOfClass:TC] && v.bounds.size.height > w.bounds.size.height * 0.6) { tv = v; break; }
            [stack addObjectsFromArray:v.subviews];
        }
        gBigTiling = tv;
    }
    if (!tv) return;
    // 4.6.3: off: Apple's own photo viewer layout (this only puts back anything an older version framed)
    BOOL want = NO; (void)gFramePref; (void)Shown;
    // only a photo / video that fills the screen top to bottom gets framed (squares and wide ones stay as they are)
    UIView *contentTile = nil;
    if (want) {
        CGFloat hh = ContentHeight(tv, w, &contentTile);
        // 4.6.2: measured inside a framed tile it reads smaller: undo that tile's scale
        CGFloat k = 1;
        for (UIView *p = contentTile; p && p != tv; p = p.superview) if ([p.layer.mask.name isEqualToString:@"pg.tile"] || !CATransform3DIsIdentity(p.layer.sublayerTransform)) k *= MAX(0.01, p.layer.sublayerTransform.m22);
        CGFloat untransformed = hh / k / MAX(0.01, tv.transform.d);
        if (untransformed < w.bounds.size.height * 0.9) want = NO;
    }
    // 4.6.2: only the photo on screen is framed, drawn inside its own tile (its sublayerTransform and a rounded
    // mask): the pager and the photos next to it are never touched, so swiping pages normally (tall photos too),
    // nothing around it shows, and the next photo slides in whole and is framed once the swipe settles
    if (!CGAffineTransformIsIdentity(tv.transform)) [UIView performWithoutAnimation:^{ tv.transform = CGAffineTransformIdentity; }];
    if (!CATransform3DIsIdentity(tv.layer.sublayerTransform) || [tv.layer.mask.name isEqualToString:@"pg.clip"]) {
        [CATransaction begin]; [CATransaction setDisableActions:YES];
        [tv.layer removeAnimationForKey:@"pg.frame"]; tv.layer.sublayerTransform = CATransform3DIdentity; tv.layer.mask = nil;
        [CATransaction commit];
    }
    BOOL moving = NO;
    for (UIView *p = tv; p && !moving; p = p.superview)
        if ([p isKindOfClass:[UIScrollView class]]) { UIScrollView *sv = (UIScrollView *)p; moving = sv.isDragging || sv.isDecelerating || sv.isTracking; }
    // the tile on screen: the tiling view's child under the middle of the screen
    UIView *T = nil;
    if (w) {
        CGPoint mid = CGPointMake(w.bounds.size.width / 2, w.bounds.size.height / 2);
        for (UIView *v in tv.subviews) {
            if (v.hidden || v.bounds.size.height < 200) continue;
            if (CGRectContainsPoint([v convertRect:v.bounds toView:nil], mid)) { T = v; break; }
        }
    }
    if (want && T) {
        NSMutableArray *q = [NSMutableArray arrayWithObject:T]; int n = 0;
        while (q.count && n++ < 120) {
            UIView *v = q.firstObject; [q removeObjectAtIndex:0];
            if ([v isKindOfClass:[UIScrollView class]]) {
                UIScrollView *sv = (UIScrollView *)v;
                if (sv.zoomScale > sv.minimumZoomScale + 0.01 || sv.isZooming || sv.isZoomBouncing) want = NO;
                if (sv.isDragging || sv.isDecelerating) moving = YES;
            }
            [q addObjectsFromArray:v.subviews];
        }
    }
    if (live && moving) return;   // decided again once the swipe settles
    static __weak UIView *gFramedTile;
    UIView *old = gFramedTile;
    if (!want) T = nil;
    // put a tile back to full screen
    void (^unframe)(UIView *, BOOL) = ^(UIView *v, BOOL animated) {
        if (!v) return;
        CALayer *L = v.layer; CAShapeLayer *mk = [L.mask.name isEqualToString:@"pg.tile"] ? (CAShapeLayer *)L.mask : nil;
        if (CATransform3DIsIdentity(L.sublayerTransform) && !mk) return;
        if (animated && v.window) {
            CASpringAnimation *a = [CASpringAnimation animationWithKeyPath:@"sublayerTransform"];
            a.fromValue = [NSValue valueWithCATransform3D:((CALayer *)L.presentationLayer ?: L).sublayerTransform];
            a.toValue = [NSValue valueWithCATransform3D:CATransform3DIdentity];
            a.mass = 1; a.stiffness = pow(2 * M_PI / 0.42, 2); a.damping = 2 * 0.86 * sqrt(a.stiffness); a.duration = a.settlingDuration;
            [L addAnimation:a forKey:@"pg.frame"];
            if (mk) {
                CASpringAnimation *b = [a copy]; b.keyPath = @"path";
                b.fromValue = (__bridge id)(((CAShapeLayer *)mk.presentationLayer ?: mk).path);
                b.toValue = (__bridge id)[UIBezierPath bezierPathWithRoundedRect:v.bounds cornerRadius:0].CGPath;
                [mk addAnimation:b forKey:@"pg.tile"];
                __weak CALayer *wl = L;
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(a.duration * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                    CALayer *l = wl; if (l && l.mask == mk && CATransform3DIsIdentity(l.sublayerTransform)) l.mask = nil;
                });
            }
        } else { [L removeAnimationForKey:@"pg.frame"]; L.mask = nil; }
        [CATransaction begin]; [CATransaction setDisableActions:YES];
        L.sublayerTransform = CATransform3DIdentity;
        if (mk) mk.path = [UIBezierPath bezierPathWithRoundedRect:v.bounds cornerRadius:0].CGPath;
        [CATransaction commit];
    };
    for (UIView *v in tv.subviews) if (v != T && v != old) unframe(v, NO);
    if (old && old != T) { unframe(old, old.window && CGRectIntersectsRect([old convertRect:old.bounds toView:nil], w.bounds) && !moving && T == nil); gFramedTile = nil; }
    gFramed = T != nil;
    if (!T) return;
    UINavigationBar *nb = gNavBar;
    CGFloat H = T.bounds.size.height, W = T.bounds.size.width;
    CGFloat top = nb.window ? CGRectGetMaxY([nb convertRect:nb.bounds toView:nil]) + 10 : w.safeAreaInsets.top + 64;
    UIView *film = FindFilmstrip(w, 0);
    CGFloat bottom = film ? [film convertRect:film.bounds toView:nil].origin.y - 6 : [tb convertRect:tb.bounds toView:nil].origin.y - 60;
    UIView *gv = nil; for (UIView *x in [tb viewWithTag:BOTTOM_TAG].subviews) if ([x.accessibilityIdentifier isEqualToString:@"video"] && !x.hidden) gv = x;
    if (gv) bottom = MIN(bottom, [gv convertRect:gv.bounds toView:nil].origin.y - 8);
    CGFloat sc = MIN((bottom - top) / H, (W - 28) / W);
    sc = MAX(0.5, MIN(1, sc));
    CGRect tw = [T convertRect:T.bounds toView:nil];
    CGFloat ty = (top + bottom) / 2 - CGRectGetMidY(tw);
    CATransform3D t = CATransform3DScale(CATransform3DMakeTranslation(0, ty, 0), sc, sc, 1);
    CGRect B = T.bounds;
    CGRect clip = CGRectMake(CGRectGetMidX(B) - W * sc / 2, CGRectGetMidY(B) + ty - H * sc / 2, W * sc, H * sc);
    CGPathRef path = [UIBezierPath bezierPathWithRoundedRect:clip cornerRadius:26].CGPath;
    CALayer *L = T.layer;
    CAShapeLayer *mk = [L.mask.name isEqualToString:@"pg.tile"] ? (CAShapeLayer *)L.mask : nil;
    if (mk && CATransform3DEqualToTransform(L.sublayerTransform, t) && CGRectEqualToRect(mk.frame, B) && old == T) return;
    BOOL fresh = old != T || !mk;
    if (!mk) {
        mk = [CAShapeLayer layer]; mk.name = @"pg.tile";
        [CATransaction begin]; [CATransaction setDisableActions:YES];
        mk.frame = B; mk.path = [UIBezierPath bezierPathWithRoundedRect:B cornerRadius:0].CGPath; L.mask = mk;
        [CATransaction commit];
    }
    if (fresh && T.window) {
        CASpringAnimation *a = [CASpringAnimation animationWithKeyPath:@"sublayerTransform"];
        a.fromValue = [NSValue valueWithCATransform3D:((CALayer *)L.presentationLayer ?: L).sublayerTransform];
        a.toValue = [NSValue valueWithCATransform3D:t];
        a.mass = 1; a.stiffness = pow(2 * M_PI / 0.42, 2); a.damping = 2 * 0.86 * sqrt(a.stiffness); a.duration = a.settlingDuration;
        [L addAnimation:a forKey:@"pg.frame"];
        CASpringAnimation *b = [a copy]; b.keyPath = @"path";
        b.fromValue = (__bridge id)(((CAShapeLayer *)mk.presentationLayer ?: mk).path);
        b.toValue = (__bridge id)path;
        [mk addAnimation:b forKey:@"pg.tile"];
    }
    [CATransaction begin]; [CATransaction setDisableActions:YES];
    L.sublayerTransform = t; mk.frame = B; mk.path = path;
    [CATransaction commit];
    gFramedTile = T;
}

@implementation PGTarget
+ (instancetype)shared { static PGTarget *t; static dispatch_once_t o; dispatch_once(&o, ^{ t = [PGTarget new]; }); return t; }
- (void)down:(PGButton *)b { }
- (void)up:(PGButton *)b { }
- (void)tap:(PGButton *)b {
    NSString *k = b.kind;
    if ([k isEqualToString:@"edit"]) {
        UIBarButtonItem *ed = gEditItem;
        if (!ed) {
            // Find Apple's Edit in the top bar of this window.
            NSMutableArray *stack = [NSMutableArray arrayWithObject:b.window ?: [UIView new]];
            int guard = 0;
            while (stack.count && guard++ < 4000 && !ed) {
                UIView *v = stack.lastObject; [stack removeLastObject];
                if ([v isKindOfClass:[UINavigationBar class]])
                    for (UINavigationItem *ni in ((UINavigationBar *)v).items)
                        for (UIBarButtonItem *it in ni.rightBarButtonItems) if ([ItemKind(it) isEqualToString:@"edit"]) ed = it;
                [stack addObjectsFromArray:v.subviews];
            }
            gEditItem = ed;
        }
        Forward(ed);
    }
    BOOL wasFav = [ItemSymbolText(AppleItem(@"heart")) containsString:@"heart.fill"];
    if ([k isEqualToString:@"trash"]) { gTrashAt = CACurrentMediaTime(); gTrashButton = b; }
    if (![k isEqualToString:@"edit"]) Forward(AppleItem(k));
    if ([k isEqualToString:@"heart"]) {
        UIImageView *iv = b.imageView;
        CAKeyframeAnimation *pop = [CAKeyframeAnimation animationWithKeyPath:@"transform.scale"];
        if (!wasFav) {
            // Favorited: the heart fills, pops, and little hearts burst out.
            b.accessibilityValue = @"heart.fill";
            [b setImage:Sym(@"heart.fill", 17) forState:UIControlStateNormal];
            pop.values = @[@1, @0.55, @1.45, @0.88, @1.08, @1];
            pop.keyTimes = @[@0, @0.12, @0.38, @0.6, @0.8, @1];
            pop.duration = 0.6;
            UIView *host = b.superview;
            CGPoint c = b.center;
            for (int i = 0; i < 8; i++) {
                UIImageView *h = [[UIImageView alloc] initWithImage:Sym(@"heart.fill", 7 + (i % 3) * 2)];
                h.tintColor = i % 2 ? UIColor.whiteColor : [UIColor colorWithRed:1 green:0.42 blue:0.55 alpha:1];
                h.center = c;
                h.alpha = 0;
                h.userInteractionEnabled = NO;
                [host addSubview:h];
                CGFloat a = (M_PI * 2 / 8) * i - M_PI_2 + ((i % 2) ? 0.2 : -0.1);
                CGFloat r = 30 + (i % 3) * 7;
                [UIView animateWithDuration:0.12 delay:0.08 options:0 animations:^{ h.alpha = 1; } completion:nil];
                [UIView animateWithDuration:0.6 delay:0.08 usingSpringWithDamping:0.7 initialSpringVelocity:0.9 options:0 animations:^{
                    h.center = CGPointMake(c.x + cos(a) * r, c.y + sin(a) * r);
                    h.transform = CGAffineTransformMakeRotation((i % 2 ? 0.4 : -0.4));
                } completion:nil];
                [UIView animateWithDuration:0.3 delay:0.42 options:0 animations:^{
                    h.alpha = 0; h.transform = CGAffineTransformScale(h.transform, 0.4, 0.4);
                } completion:^(BOOL d) { [h removeFromSuperview]; }];
            }
        } else {
            b.accessibilityValue = @"heart";
            [b setImage:Sym(@"heart", 17) forState:UIControlStateNormal];
            pop.values = @[@1, @0.7, @1.12, @1];
            pop.keyTimes = @[@0, @0.3, @0.65, @1];
            pop.duration = 0.4;
        }
        pop.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseOut];
        [iv.layer addAnimation:pop forKey:@"pop"];
    }
    // Apple's buttons change (heart fills, play becomes pause): refresh soon.
    for (NSNumber *d in @[@0.05, @0.25, @0.6])
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(d.doubleValue * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            UIToolbar *t = gToolbar; if (t) { @try { LayoutBottom(t); } @catch (__unused id e) {} }
        });
}
- (void)tick:(CADisplayLink *)link {   // (FramePhoto above)
    UIToolbar *tb = gToolbar;
    UIView *c = [tb viewWithTag:BOTTOM_TAG];
    if (!tb.window || tb.hidden) gWasSelect = NO;
    if (!tb.window || !c || c.hidden) { FramePhoto(nil, NO); [gLink invalidate]; gLink = nil; return; }
    static NSUInteger frame; frame++;
    @try {
        if (frame % 2 == 0) FramePhoto(tb, YES);
        if (frame % 12 == 0) LayoutBottom(tb);
        if (frame % 20 == 9) StyleFilmstrip(tb.window);
        if (frame % 30 == 2) {
            UINavigationBar *n = gNavBar;
            CGFloat topBand = n.window ? CGRectGetMaxY([n convertRect:n.bounds toView:nil]) : 100;
            UIView *film = FindFilmstrip(tb.window, 0);
            CGFloat bottomBand = film ? [film convertRect:film.bounds toView:nil].origin.y : [tb convertRect:tb.bounds toView:nil].origin.y;
            HideBarBackgrounds(tb.window, topBand, bottomBand);
        }
        PGScrubber *scrub = nil;
        for (UIView *v in c.subviews) if ([v isKindOfClass:[PGScrubber class]]) scrub = (PGScrubber *)v;
        if (scrub && !scrub.hidden) {
            if (frame % 15 == 1 || !gAVPlayer) gAVPlayer = CurrentPlayer(tb.window);
            if (gLoop) LoopTick(gAVPlayer);
            AVPlayer *p = gAVPlayer;
            CMTime dur = p.currentItem.duration, now = p.currentTime;
            (void)dur;
            if (p && Dur(p) > 0 && !gScrubbing) scrub.progress = CMTimeGetSeconds(now) / Dur(p);
            gVideoDebug = [NSString stringWithFormat:@"using %.1f/%.1f r%.1f | %@", CMTimeGetSeconds(now), Dur(p), p.rate, gPlayersDebug];
        }
        if (frame % 10 == 0) UpdateDebug(tb.window);
        UINavigationBar *nb = gNavBar;
        if ((!nb || nb.window != tb.window) && frame % 30 == 3) {
            NSMutableArray *stack = [NSMutableArray arrayWithObject:tb.window];
            int guard = 0; nb = nil;
            while (stack.count && guard++ < 3000 && !nb) {
                UIView *v = stack.lastObject; [stack removeLastObject];
                if ([v isKindOfClass:[UINavigationBar class]] && !v.hidden && v.alpha > 0.01 && ((UINavigationBar *)v).topItem.rightBarButtonItems.count) nb = (UINavigationBar *)v;
                else [stack addObjectsFromArray:v.subviews];
            }
            if (nb) gNavBar = nb;
        }
        if (nb && frame % 12 == 6) LayoutTop(nb);
    } @catch (__unused id e) {}
}
@end

static void StartLink(void) {
    if (gLink) return;
    gLink = [CADisplayLink displayLinkWithTarget:[PGTarget shared] selector:@selector(tick:)];
    if (@available(iOS 15.0, *)) gLink.preferredFrameRateRange = CAFrameRateRangeMake(30, 60, 60);
    [gLink addToRunLoop:[NSRunLoop mainRunLoop] forMode:NSRunLoopCommonModes];
}


#pragma mark - iOS 26 tab bar (3.6)

// Library + Collections in one glass pill, Search in its own circle on the right (For You is hidden). While the
// library scrolls, the pill shrinks to a circle and Years / Months / All take the middle (like iOS 26), then it
// comes back. All of it is Photos26's own (Apple's tab bar is hidden under it); the buttons switch Apple's tabs.
static BOOL gTabSeg;                 // showing Years / Months / All
static CFTimeInterval gTabSegUntil;
static __weak UITabBar *gTabBar;
static __weak UIViewController *gVCLib, *gVCCol, *gVCSearch;
static void LayoutTab26(UITabBar *tb, BOOL animated);

static UITabBarController *TabCtl(UITabBar *tb) {
    id d = tb.delegate;
    if ([d isKindOfClass:[UITabBarController class]]) return d;
    for (UIResponder *r = tb; r; r = r.nextResponder) if ([r isKindOfClass:[UITabBarController class]]) return (UITabBarController *)r;
    return nil;
}
static BOOL LibSelected(void) {
    UITabBar *tb = gTabBar; UITabBarController *tbc = TabCtl(tb);
    return tbc && gVCLib && tbc.selectedViewController == gVCLib;
}
static BOOL TabOwnsSeg(void) {
    return gEnabled && gTab26 && !gInMessages && gTabBar.window && [gSegBar isKindOfClass:[UISegmentedControl class]];
}
// Apple's segment for one of ours: by its title, else its usual place
static NSInteger SegIndex(UISegmentedControl *sc, NSString *mine) {
    NSArray *want = [mine isEqualToString:@"Years"] ? @[@"years"] : [mine isEqualToString:@"Months"] ? @[@"months"] : @[@"all photos", @"all"];
    for (NSInteger i = 0; i < sc.numberOfSegments; i++) { NSString *t = [sc titleForSegmentAtIndex:i].lowercaseString; if (t && [want containsObject:t]) return i; }
    NSInteger fb = [mine isEqualToString:@"Years"] ? 0 : [mine isEqualToString:@"Months"] ? 1 : sc.numberOfSegments - 1;
    return fb < sc.numberOfSegments ? fb : -1;
}
// 3.6.1: by direction (like iOS 26): scrolling up (back in time) opens Years / Months / All, scrolling down closes it
static void TabSetSeg(BOOL on) {
    if (on == gTabSeg || (on && !LibSelected())) return;
    gTabSeg = on; UITabBar *tb = gTabBar; if (tb) LayoutTab26(tb, YES);
}
// 4.4.1: while the lens is held or landing, scrolling doesn't switch the bar (it switched under the finger and
// the lens hovered everything); the last switch asked for runs once the lens has landed
static BOOL gLensBusy;
static int gSegPending = -1;
// 4.5: iOS 26: as the grid starts scrolling up, Library / Collections shrink a little with the finger (before the
// bar turns into Years / Months / All); they spring back if the scroll stops short
static CGFloat gPreShrink;
static CGRect gPillR;   // 4.7.9: the pill's laid-out frame (it shrinks by frame)
static CGRect TabShrunk(CGRect r, CGFloat p) {
    CGFloat sc = 1 - 0.05 * MAX(0, MIN(1, p));
    CGPoint P = CGPointMake(CGRectGetMinX(r) + r.size.width * 0.75, CGRectGetMidY(r));
    return CGRectMake(P.x + (r.origin.x - P.x) * sc, P.y + (r.origin.y - P.y) * sc, r.size.width * sc, r.size.height * sc);
}
static CFTimeInterval gPreShrinkAt;
static NSArray<UIView *> *TabShrinkViews(UIView *c) {
    NSMutableArray *a = [NSMutableArray array];
    for (UIView *v in c.subviews) {
        NSString *i = v.accessibilityIdentifier;
        if ([i isEqualToString:@"tab_lib"] || [i isEqualToString:@"tab_col"] || [i isEqualToString:@"tab_hl"] || [i hasSuffix:@"_blue"]) [a addObject:v];
        else if ([v isKindOfClass:NSClassFromString(@"PGLiquidLens")] && !((PGLiquidLens *)v).lifted) [a addObject:v];
    }
    return a;
}
static UIView *TabPillIn(UIView *c) { for (UIView *v in c.subviews) if ([v.accessibilityIdentifier isEqualToString:@"tab_pill"]) return v; return nil; }
static void TabPreShrink(CGFloat p, BOOL animated) {
    UITabBar *tb = gTabBar; UIView *c = [tb viewWithTag:TAB_TAG]; UIView *pill = TabPillIn(c);
    if (!c || !pill) return;
    p = MAX(0, MIN(1, p));
    if (fabs(p - gPreShrink) < 0.002 && !animated) return;
    gPreShrink = p;
    // 4.5.1: measured from iOS 26's recording: icons and labels go ~5% smaller (83 -> 79 px at 3x) and drift right,
    // i.e. about a point three quarters along the pill
    if (CGRectIsEmpty(gPillR)) return;
    CGRect base = gPillR;
    CGPoint P = CGPointMake(CGRectGetMinX(base) + base.size.width * 0.75, CGRectGetMidY(base));
    CGFloat sc = 1 - 0.05 * p;
    CGRect pf = TabShrunk(base, p);
    void (^a)(void) = ^{
        pill.transform = CGAffineTransformIdentity; pill.frame = pf; [pill layoutIfNeeded];   // 4.7.9: by frame (no gray glass)
        for (UIView *v in TabShrinkViews(c)) {
            CGPoint q = v.center;
            v.transform = p == 0 ? CGAffineTransformIdentity : CGAffineTransformMake(sc, 0, 0, sc, (q.x - P.x) * (sc - 1), (q.y - P.y) * (sc - 1));
        }
    };
    if (animated) [UIView animateWithDuration:0.45 delay:0 usingSpringWithDamping:0.7 initialSpringVelocity:0 options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction animations:a completion:nil];
    else [UIView performWithoutAnimation:a];
    if (p > 0) {
        gPreShrinkAt = CACurrentMediaTime();
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.22 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            if (gPreShrink > 0 && CACurrentMediaTime() - gPreShrinkAt >= 0.2) TabPreShrink(0, YES);
        });
    }
}
static void TabScrolled(CGFloat run, BOOL atBottom, BOOL nearBottom) {
    if (!gLensBusy && !gTabSeg && !atBottom && !nearBottom) {
        if (run < 0 && run > -30) TabPreShrink(-run / 30, NO);
        else if (run >= 0 && gPreShrink > 0) TabPreShrink(0, YES);
    }
    if (gLensBusy) {
        if (atBottom) gSegPending = 0;
        else if (!nearBottom && run < -30) gSegPending = 1;
        return;
    }
    if (atBottom) { TabSetSeg(NO); return; }
    // 3.9.3: at the bottom it stays Library / Collections, even while a finger pulls the grid up a little
    if (nearBottom) return;
    if (run < -30) TabSetSeg(YES);   // 3.6.3: stays open until the bottom
}

static void TintItem(UIButton *b, BOOL on);
static void TintAny(UIButton *b, BOOL on);
static UIView *BlueTwin(UIButton *b, BOOL plain);
static UIColor *GIcon(void);
static CGFloat CoverFrac(CGRect lens, CGRect item) {
    CGFloat ov = MIN(CGRectGetMaxX(lens), CGRectGetMaxX(item)) - MAX(CGRectGetMinX(lens), CGRectGetMinX(item));
    CGFloat f = MAX(0, MIN(1, ov / MAX(1, MIN(lens.size.width, item.size.width))));
    return f * f * (3 - 2 * f);   // smoothstep
}
// everything of a tab item except where the lens is (no double copy under the see-through lens)
static void HoleMask(UIView *b, CGRect hole) {
    CAShapeLayer *m = [b.layer.mask isKindOfClass:[CAShapeLayer class]] ? (CAShapeLayer *)b.layer.mask : nil;
    if (!m) { m = [CAShapeLayer layer]; m.fillRule = kCAFillRuleEvenOdd; m.actions = @{ @"path": [NSNull null], @"frame": [NSNull null], @"bounds": [NSNull null], @"position": [NSNull null] }; b.layer.mask = m; }
    m.frame = b.layer.bounds;
    UIBezierPath *p = [UIBezierPath bezierPathWithRect:CGRectInset(b.bounds, -40, -40)];
    [p appendPath:[UIBezierPath bezierPathWithRoundedRect:hole cornerRadius:MIN(hole.size.width, hole.size.height) / 2]];
    m.path = p.CGPath;
}
// a coloured copy of a tab item (blue; or plain for Years / Months / All), same place and layout, shown only
// while the lens captures
static UIView *BlueTwin(UIButton *b, BOOL plain) {
    UIView *c = b.superview; NSString *ident = [b.accessibilityIdentifier stringByAppendingString:@"_blue"];
    UIView *t = nil;
    for (UIView *v in c.subviews) if ([v.accessibilityIdentifier isEqualToString:ident]) { t = v; break; }
    if (t) { t.transform = CGAffineTransformIdentity; t.alpha = 1; }   // 4.5: it may still be grown from the last lift; 4.7.3: faded
    UIImageView *iv = [b viewWithTag:1]; UILabel *l = (UILabel *)[b viewWithTag:2];
    if (!iv && !l) l = b.titleLabel;
    UIColor *col = plain ? GIcon() : [UIColor systemBlueColor];
    if (!t) {
        t = [UIView new]; t.accessibilityIdentifier = ident; t.userInteractionEnabled = NO;
        UIImageView *i2 = [UIImageView new]; i2.tag = 1; [t addSubview:i2];
        UILabel *l2 = [UILabel new]; l2.tag = 2; [t addSubview:l2];
        [c insertSubview:t aboveSubview:b];
    }
    t.layer.hidden = YES;
    t.transform = CGAffineTransformIdentity; t.frame = b.frame;
    UIImageView *i2 = [t viewWithTag:1]; UILabel *l2 = (UILabel *)[t viewWithTag:2];
    i2.hidden = !iv;
    if (iv) { i2.image = iv.image; i2.contentMode = iv.contentMode; i2.frame = iv.frame; i2.tintColor = col; }
    l2.hidden = !l;
    if (l) { l2.text = l.text; l2.font = l.font; l2.textAlignment = l.textAlignment; l2.frame = [l convertRect:l.bounds toView:b]; l2.textColor = col; l2.hidden = l.hidden; l2.alpha = l.alpha; }
    return t;
}
static void TintAny(UIButton *b, BOOL on) {
    if ([b viewWithTag:1]) { TintItem(b, on); return; }
    [b setTitleColor:GIcon() forState:UIControlStateNormal];
}
static void TintItemFrac(UIButton *b, CGFloat t) {
    CGFloat r0, g0, b0, a0, r1, g1, b1, a1;
    UIColor *off = [GIcon() resolvedColorWithTraitCollection:b.traitCollection], *on = [[UIColor systemBlueColor] resolvedColorWithTraitCollection:b.traitCollection];
    if (![off getRed:&r0 green:&g0 blue:&b0 alpha:&a0] || ![on getRed:&r1 green:&g1 blue:&b1 alpha:&a1]) { TintItem(b, t > 0.5); return; }
    UIColor *c = [UIColor colorWithRed:r0 + (r1 - r0) * t green:g0 + (g1 - g0) * t blue:b0 + (b1 - b0) * t alpha:a0 + (a1 - a0) * t];
    UIImageView *iv = [b viewWithTag:1]; UILabel *l = (UILabel *)[b viewWithTag:2];
    iv.tintColor = c; if (l) l.textColor = c;
}
static __weak UIViewController *gSearchPrev;
static void SearchFocus(void);
@interface PGTabTarget : NSObject
+ (instancetype)shared;
- (void)go:(UIViewController *)vc;
- (void)hoverIn:(UIView *)c at:(CGPoint)p state:(UIGestureRecognizerState)st;
@end
static BOOL gSearchHold, gSearchLeaving, gSearchArriving;
static void SearchTick(UIWindow *w);
// 3.9.3: tapping the tab you're already on: the lens swells a little and settles (like iOS 26)
static void LensPulse(void) {
    UITabBar *tb = gTabBar; UIView *c = [tb viewWithTag:TAB_TAG]; UIView *lens = nil;
    for (UIView *v in c.subviews) if ([NSStringFromClass(v.class) isEqualToString:@"PGLiquidLens"]) lens = v;
    if (!lens || lens.alpha < 0.05) return;
    if ([lens isKindOfClass:[PGLiquidLens class]] && ((PGLiquidLens *)lens).lifted) return;   // 4.7.1: it just lifted and settles instead
    [UIView animateWithDuration:0.14 delay:0 options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionCurveEaseOut animations:^{ lens.transform = CGAffineTransformMakeScale(1.14, 1.2); } completion:^(BOOL f) {
        [UIView animateWithDuration:0.5 delay:0 usingSpringWithDamping:0.5 initialSpringVelocity:0 options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction animations:^{ lens.transform = CGAffineTransformIdentity; } completion:nil];
    }];
}
@implementation PGTabTarget
+ (instancetype)shared { static PGTabTarget *t; static dispatch_once_t o; dispatch_once(&o, ^{ t = [PGTabTarget new]; }); return t; }
- (void)go:(UIViewController *)vc {
    UITabBar *tb = gTabBar; UITabBarController *tbc = TabCtl(tb);
    if (!tbc || !vc || ![tbc.viewControllers containsObject:vc]) return;
    id<UITabBarControllerDelegate> d = tbc.delegate;
    BOOL ok = YES;
    if ([d respondsToSelector:@selector(tabBarController:shouldSelectViewController:)]) ok = [d tabBarController:tbc shouldSelectViewController:vc];
    if (!ok) return;
    // 3.9: Search remembers where it came from (its X / left circle go back there) and opens the keyboard
    UIViewController *prev = tbc.selectedViewController;
    if (vc == prev && (vc == gVCLib || vc == gVCCol)) LensPulse();
    if (vc == gVCSearch && (prev == gVCLib || prev == gVCCol)) gSearchPrev = prev;
    if (vc == gVCSearch && prev != gVCSearch) gSearchArriving = YES;   // the search circle grows into the pill
    tbc.selectedViewController = vc;
    if (vc == gVCSearch) { if (tb.window) SearchTick(tb.window); }
    if (vc == gVCSearch) { dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ SearchFocus(); }); }
    if ([d respondsToSelector:@selector(tabBarController:didSelectViewController:)]) [d tabBarController:tbc didSelectViewController:vc];
    if (vc != gVCLib && gTabSeg) gTabSeg = NO;
    LayoutTab26(tb, YES);
}
// 4.7.1: pressing a tab lifts the lens right away (on touch down, not on release: no delay) and it glides over
// to the tab under your finger; letting go settles it there. Works for the tab you're on too (it lifts and
// settles in place), and again while the lens is still landing from the last tap.
static BOOL gTapLift;
static __weak UIButton *gTapButton;
static __weak UILongPressGestureRecognizer *gHoverLP;
- (PGLiquidLens *)lensIn:(UIView *)c { for (UIView *v in c.subviews) if ([v isKindOfClass:[PGLiquidLens class]]) return (PGLiquidLens *)v; return nil; }
- (void)touched:(UIButton *)b {
    NSString *i = b.accessibilityIdentifier;
    if (!([i isEqualToString:@"tab_lib"] || [i isEqualToString:@"tab_col"] || [i isEqualToString:@"Years"] || [i isEqualToString:@"Months"] || [i isEqualToString:@"All"])) return;
    UIView *c = b.superview; PGLiquidLens *lens = [self lensIn:c];
    if (!lens || lens.alpha < 0.05 || ![PGLiquidLens available] || lens.following) return;
    // 4.7.2: in Years / Months / All, Library / Collections aren't what the lens is on (pressing Library picked Years)
    BOOL isTab = [i hasPrefix:@"tab_"];
    if (isTab == gTabSeg) return;
    CGPoint from = lens.center;
    gTapLift = YES; gTapButton = b;
    lens.gentle = YES;   // 4.7.3: a tap glides on the softer spring (it felt fast more than smooth)
    [self hoverIn:c at:from state:UIGestureRecognizerStateBegan];
    if (!lens.lifted || !lens.following) { gTapLift = NO; return; }
    [self hoverIn:c at:b.center state:UIGestureRecognizerStateChanged];
}
- (BOOL)tapEnd:(UIButton *)b {
    if (!gTapLift) return NO;
    gTapLift = NO;
    [self hoverIn:b.superview at:b.center state:UIGestureRecognizerStateEnded];
    return YES;
}
- (void)released:(UIButton *)b { [self tapEnd:b]; }
- (void)lib:(UIButton *)b { if ([self tapEnd:b]) return; [self go:gVCLib]; }
- (void)col:(UIButton *)b { if ([self tapEnd:b]) return; [self go:gVCCol]; }
- (void)search:(UIButton *)b { [self go:gVCSearch]; }
- (void)seg:(UIButton *)b {
    UISegmentedControl *sc = (UISegmentedControl *)gSegBar;
    if (![sc isKindOfClass:[UISegmentedControl class]]) return;
    NSInteger i = SegIndex(sc, b.accessibilityIdentifier);
    if (i < 0) return;
    if ([self tapEnd:b]) return;   // 4.7.1: the lens carries it over (its release lands here again, gTapLift off)
    if (sc.selectedSegmentIndex != i) { sc.selectedSegmentIndex = i; [sc sendActionsForControlEvents:UIControlEventValueChanged]; }
    UITabBar *tb = gTabBar; if (tb) LayoutTab26(tb, YES);
}
// 3.6.1: hold and slide across Library / Collections: the highlight follows the finger (like Liquid Glass's tab
// bar) and lets go on the tab under it
- (void)hover:(UILongPressGestureRecognizer *)g {
    if (g.state == UIGestureRecognizerStateBegan) {
        gTapLift = NO; gHoverLP = g;   // a hold takes over from the press
        for (UIView *v in g.view.subviews) if ([v isKindOfClass:[PGLiquidLens class]]) ((PGLiquidLens *)v).gentle = NO;
    }
    [self hoverIn:g.view at:[g locationInView:g.view] state:g.state];
}
- (void)hoverIn:(UIView *)c at:(CGPoint)p state:(UIGestureRecognizerState)st {
    // 3.8: hold and slide: the selection lifts into real liquid glass (PGLiquidLens, a port of Alexey Demin's
    // LiquidLensView), follows the finger, and settles into the tab you let go on.
    // 3.9: the same for Years / Months / All
    UIButton *bLib = nil, *bCol = nil; PGLiquidLens *lens = nil; UIView *shl = nil;
    NSMutableArray<UIButton *> *segBs = [NSMutableArray array];
    for (UIView *v in c.subviews) {
        NSString *ident = v.accessibilityIdentifier;
        if ([ident isEqualToString:@"tab_lib"]) bLib = (UIButton *)v;
        if ([ident isEqualToString:@"tab_col"]) bCol = (UIButton *)v;
        if ([ident isEqualToString:@"tab_shl"]) shl = v;
        if ([v isKindOfClass:[UIButton class]] && ([ident isEqualToString:@"Years"] || [ident isEqualToString:@"Months"] || [ident isEqualToString:@"All"])) [segBs addObject:(UIButton *)v];
        if ([v isKindOfClass:[PGLiquidLens class]]) lens = (PGLiquidLens *)v;
    }
    [segBs sortUsingComparator:^NSComparisonResult(UIButton *a, UIButton *b) { return a.frame.origin.x < b.frame.origin.x ? NSOrderedAscending : NSOrderedDescending; }];
    BOOL segMode = gTabSeg && segBs.count == 3 && segBs[0].alpha > 0.5;
    // 3.9.3: holding the Library circle beside Years / Months / All opens the whole tab bar (they hide until the
    // next scroll up), and the lens hovers Library / Collections
    if (st == UIGestureRecognizerStateBegan && segMode && bLib && p.x < CGRectGetMaxX(bLib.frame) + 6) {
        gTabSeg = NO; UITabBar *tb0 = gTabBar;
        if (tb0) { [UIView performWithoutAnimation:^{ LayoutTab26(tb0, NO); }]; LayoutTab26(tb0, YES); }
        segMode = NO;
    }
    if (!lens || (!segMode && (!bLib || !bCol))) return;
    NSArray<UIButton *> *items = segMode ? segBs : @[bLib, bCol];
    if (st == UIGestureRecognizerStateBegan && !segMode && !(bCol.alpha > 0.5)) return;
    UIButton *under = items.firstObject; CGFloat best = CGFLOAT_MAX;
    for (UIButton *b in items) { CGFloat d = fabs(CGRectGetMidX(b.frame) - p.x); if (d < best) { best = d; under = b; } }
    UIButton *first = items.firstObject, *last = items.lastObject;
    // 4.0.3: a hold only lifts the lens when it starts on the tabs it moves across (holding the search circle
    // used to grab the nearest tab or Years / Months / All)
    static BOOL active;
    if (st == UIGestureRecognizerStateBegan) {
        CGRect span = CGRectUnion(first.frame, last.frame);
        active = CGRectContainsPoint(CGRectInset(span, -8, -10), p);
        if (!active) return;
        gLensBusy = YES;
    } else if (!active) return;
    if (st >= UIGestureRecognizerStateEnded) active = NO;
    // 4.4: UiUi's TabBar: lifted = the resting lens + 16 pt each way, and the lens keeps where in the tab it was
    // grabbed (it follows the finger's movement, not its position)
    static CGFloat grabDX; static CGSize liftSz;
    if (st == UIGestureRecognizerStateBegan) {
        CGRect rest0 = segMode ? (shl && shl.alpha > 0.01 ? shl.frame : CGRectInset(under.frame, 4, 6)) : (lens.lifted ? CGRectInset(under.frame, 5, 5) : lens.frame);
        // 4.5: iOS 26's lens is a tab + 16 pt wide and stands out above and below the bar
        liftSz = segMode ? CGSizeMake(rest0.size.width + 16, rest0.size.height + 18) : CGSizeMake(under.frame.size.width + 16, under.frame.size.height + 14);
        grabDX = CGRectGetMidX(under.frame) - p.x;
    }
    CGFloat w = liftSz.width, h = liftSz.height;
    CGFloat x0 = CGRectGetMinX(first.frame) - 3, x1 = CGRectGetMaxX(last.frame) + 3 - w;
    CGFloat cy = CGRectGetMidY(first.frame);
    // the glass the items sit on (the biggest one under all of them)
    UIView *bar = nil;
    for (UIView *v in c.subviews) if ([v isKindOfClass:[PGGlass class]] && !v.hidden && v.alpha > 0.01 && CGRectContainsPoint(v.frame, first.center) && CGRectContainsPoint(v.frame, last.center) && (!bar || v.frame.size.width > bar.frame.size.width)) bar = v;
    if (st == UIGestureRecognizerStateBegan || st == UIGestureRecognizerStateChanged) {
        CGRect r = CGRectMake(MAX(x0, MIN(x1, p.x + grabDX - w / 2)), cy - h / 2, w, h);
        lens.targetFrame = r;
        if (st == UIGestureRecognizerStateBegan) {
            if (segMode && !lens.lifted) {
                // the lens takes over from the Years / Months / All highlight
                CGRect from = shl && shl.alpha > 0.01 ? shl.frame : CGRectInset(under.frame, 4, 6);
                [UIView performWithoutAnimation:^{ lens.frame = from; [lens layoutIfNeeded]; }];
                lens.restingColor = shl.backgroundColor ?: lens.restingColor;
                shl.alpha = 0;
            }
            lens.alpha = 1;
            [c bringSubviewToFront:lens];
            // 3.8.4: the items themselves turn plain; only what's seen THROUGH the lens is coloured (twins swapped
            // in just for the lens's capture), so half under the lens = half coloured
            NSMutableArray *twins = [NSMutableArray array];
            for (UIButton *b in items) { TintAny(b, NO); [twins addObject:BlueTwin(b, segMode)]; }
            NSHashTable *wtw = [NSHashTable weakObjectsHashTable]; for (UIView *t in twins) [wtw addObject:t];
            lens.captureOnly = twins;   // 4.7.5: drawn on their own (the bar's live glass stays untouched)
            NSHashTable *wits = [NSHashTable weakObjectsHashTable]; for (UIView *t in items) [wits addObject:t];
            // 3.8.5: the lens refracts only the twins (everything else hidden for its capture) and is see-through;
            // the real items get a hole where the lens is, so nothing shows twice
            lens.captureRoot = c;
            __weak UIView *wcont = c;
            lens.capturing = ^(BOOL on) {
                UIView *cc = wcont; if (!cc) return;
                static NSMutableArray *was; if (!was) was = [NSMutableArray array];
                if (on) {
                    [was removeAllObjects];
                    for (UIView *v in cc.subviews) if (![wtw containsObject:v] && !v.layer.hidden) { v.layer.hidden = YES; [was addObject:v]; }
                    for (UIView *t in wtw) t.layer.hidden = NO;
                } else {
                    for (UIView *v in was) v.layer.hidden = NO;
                    [was removeAllObjects];
                    for (UIView *t in wtw) t.layer.hidden = YES;
                }
            };
            // what the rim bends: the bar's tone inside it, darker outside it (the dark edge band of the real lens)
            __weak UIView *wbar = bar;
            // 4.2: the lens draws the bar itself (UiUi's page under the lens); the capture holds only the blue tabs
            lens.drawUnder = nil;
            lens.barColor = Dyn([UIColor colorWithWhite:0.93 alpha:1], [UIColor colorWithWhite:0.16 alpha:1]);
            lens.barRect = bar ? bar.frame : CGRectZero;
            __weak PGLiquidLens *wlens = lens;
            lens.moved = ^(CGRect f) {
                UIView *cc = wcont; if (!cc) return;
                NSMutableArray *ir = [NSMutableArray array]; for (UIView *bt in wits) [ir addObject:[NSValue valueWithCGRect:bt.frame]];
                wlens.itemRects = ir;
                UIView *b4 = wbar; if (b4) wlens.barRect = b4.frame;
                for (UIView *bt in wits) HoleMask(bt, [cc convertRect:CGRectInset(f, 3, 3) toView:bt]);
                // 4.5: UiUi's TabBar ItemView: what's seen through the lens grows 16% as it lifts (iOS 26's bigger
                // icons in the lens), on top of the bar's swell
                CGFloat k = 1 + 0.16 * MAX(0, MIN(1, wlens.expansion)), sc = b4 && !CGAffineTransformIsIdentity(b4.transform) ? 1.06 : 1;
                CGPoint P = b4 ? b4.center : CGPointZero;
                for (UIView *t in wtw) {
                    CGPoint q = t.center;
                    t.transform = CGAffineTransformMake(k * sc, 0, 0, k * sc, (q.x - P.x) * (sc - 1), (q.y - P.y) * (sc - 1));
                }
            };
            // the bar swells a little with the lens
            if (bar && NO) {   // 4.7.7: off: scaling the bar dropped Liquid Glass's live glass to gray while hovering
                CGPoint P = CGPointMake(CGRectGetMidX(bar.frame), CGRectGetMidY(bar.frame)); CGFloat sc = 1.06;
                NSMutableArray *grow = [NSMutableArray arrayWithObject:bar]; [grow addObjectsFromArray:items];
                [UIView animateWithDuration:0.4 delay:0 usingSpringWithDamping:0.7 initialSpringVelocity:0 options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction animations:^{
                    for (UIView *v in grow) {
                        CGPoint q = v.center;
                        v.transform = CGAffineTransformMake(sc, 0, 0, sc, (q.x - P.x) * (sc - 1), (q.y - P.y) * (sc - 1));
                    }
                } completion:nil];
            }
            lens.following = YES;
            [lens setLifted:YES animated:YES alongside:nil];
            // 4.7.3: if the touch goes away without an end (swiping up off the bar into the system's gesture), the
            // lens let go anyway instead of hovering forever
            __weak PGLiquidLens *wl3 = lens; __weak UIView *wc3 = c; __weak PGTabTarget *ws = self;
            __block void (^check)(void) = nil;
            void (^checkRef)(void) = ^{
                PGLiquidLens *l = wl3; UIView *cc = wc3;
                if (!l || !cc || !l.following) { check = nil; return; }
                UILongPressGestureRecognizer *lp = gHoverLP;
                BOOL held = (lp && lp.view == cc && (lp.state == UIGestureRecognizerStateBegan || lp.state == UIGestureRecognizerStateChanged)) || (gTapLift && gTapButton.isTracking);
                if (!held) { gTapLift = NO; [ws hoverIn:cc at:l.center state:UIGestureRecognizerStateEnded]; check = nil; return; }
                void (^again)(void) = check;
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.25 * NSEC_PER_SEC)), dispatch_get_main_queue(), again);
            };
            check = checkRef;
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.3 * NSEC_PER_SEC)), dispatch_get_main_queue(), checkRef);
        }
        return;
    }
    CGRect to = segMode ? CGRectInset(under.frame, 4, 6) : CGRectInset(under.frame, 5, 5);
    // 4.4: UiUi's TabBar: the lens glides to the chosen tab still lifted (still showing it through the glass),
    // lowers once it's within 8 pt, and the items go back to normal when it has landed
    lens.following = NO;
    for (UIButton *b in items) TintAny(b, !segMode && b == under);
    NSHashTable *wits2 = [NSHashTable weakObjectsHashTable]; for (UIView *t in items) [wits2 addObject:t];
    __weak UIView *wc2 = c; __weak PGLiquidLens *wl2 = lens;
    // 4.4.1: as it lowers it goes back under the items (its resting fill was covering the icon / Years Months All
    // until it fully landed), and the items come back whole
    lens.lowering = ^{
        UIView *cc = wc2; PGLiquidLens *l = wl2; if (!cc) return;
        l.moved = nil;
        for (UIView *t in wits2) { t.layer.hidden = NO; t.layer.mask = nil; }
        // 4.7.3: the lens stops showing its (bigger) blue copy as it lowers: the real tab is back on top now, and
        // both together drew the icon and its name twice
        for (UIView *v in cc.subviews) if ([v.accessibilityIdentifier hasSuffix:@"_blue"]) v.alpha = 0;
        if (l) { [cc sendSubviewToBack:l]; for (UIView *v in cc.subviews) if ([v isKindOfClass:[PGGlass class]]) [cc sendSubviewToBack:v]; }
        [UIView animateWithDuration:0.45 delay:0 usingSpringWithDamping:0.75 initialSpringVelocity:0 options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction animations:^{
            for (UIView *v in cc.subviews) if (!CGAffineTransformIsIdentity(v.transform) && ![v isKindOfClass:[PGLiquidLens class]]) v.transform = CGAffineTransformIdentity;
        } completion:nil];
    };
    lens.landed = ^{
        UIView *cc = wc2; PGLiquidLens *l = wl2; if (!cc || !l) return;
        l.moved = nil; l.capturing = nil; l.drawUnder = nil; l.captureOnly = nil;
        for (UIView *v in cc.subviews) if ([v.accessibilityIdentifier hasSuffix:@"_blue"]) { v.layer.hidden = YES; v.transform = CGAffineTransformIdentity; }
        for (UIView *t in wits2) { t.layer.hidden = NO; t.layer.mask = nil; }
        [cc sendSubviewToBack:l]; for (UIView *v in cc.subviews) if ([v isKindOfClass:[PGGlass class]]) [cc sendSubviewToBack:v];
        gLensBusy = NO;
        UITabBar *tb = gTabBar;
        BOOL on = gSegPending == 1, want = gSegPending >= 0 && on != gTabSeg; gSegPending = -1;
        if (want) TabSetSeg(on);
        if (!want || on == !gTabSeg) { if (tb) LayoutTab26(tb, YES); }
    };
    [lens landAt:to];
    if (st == UIGestureRecognizerStateEnded) {
        if (segMode) [self seg:under];
        else [self go:under == bLib ? gVCLib : gVCCol];
    } else { UITabBar *tb = gTabBar; if (tb) LayoutTab26(tb, YES); }
}
@end

static UIButton *TabItem(UIView *c, NSString *ident, NSString *sym, NSString *title, SEL action) {
    for (UIView *v in c.subviews) if ([v isKindOfClass:[UIButton class]] && [v.accessibilityIdentifier isEqualToString:ident]) return (UIButton *)v;
    UIButton *b = [UIButton buttonWithType:UIButtonTypeCustom];
    b.accessibilityIdentifier = ident;
    UIImageView *iv = [[UIImageView alloc] initWithImage:[[UIImage systemImageNamed:sym withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:title ? 23 : 23 weight:UIImageSymbolWeightSemibold]] imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate]];
    iv.tag = 1; iv.contentMode = UIViewContentModeCenter; iv.userInteractionEnabled = NO;
    [b addSubview:iv];
    if (title) {
        UILabel *l = [UILabel new]; l.tag = 2; l.text = title; l.textAlignment = NSTextAlignmentCenter; l.userInteractionEnabled = NO;
        l.font = [UIFont systemFontOfSize:12 weight:UIFontWeightSemibold];
        [b addSubview:l];
    }
    [b addTarget:[PGTabTarget shared] action:action forControlEvents:UIControlEventTouchUpInside];
    [b addTarget:[PGTabTarget shared] action:@selector(touched:) forControlEvents:UIControlEventTouchDown];
    [b addTarget:[PGTabTarget shared] action:@selector(released:) forControlEvents:UIControlEventTouchUpOutside | UIControlEventTouchCancel];
    [c addSubview:b];
    return b;
}
static void PlaceItem(UIButton *b, CGRect r, BOOL showTitle) {
    b.frame = r;
    UIImageView *iv = [b viewWithTag:1]; UILabel *l = (UILabel *)[b viewWithTag:2];
    if (l && showTitle) {
        iv.frame = CGRectMake(0, r.size.height / 2 - 22, r.size.width, 28);
        l.frame = CGRectMake(0, r.size.height / 2 + 7, r.size.width, 15);
        l.alpha = 1;
    } else { iv.frame = b.bounds; l.frame = CGRectMake(0, r.size.height / 2 + 7, r.size.width, 14); l.alpha = 0; }
}
static void TintItem(UIButton *b, BOOL on) {
    UIColor *c = on ? [UIColor systemBlueColor] : GIcon();
    UIImageView *iv = [b viewWithTag:1]; UILabel *l = (UILabel *)[b viewWithTag:2];
    if (![iv.tintColor isEqual:c]) iv.tintColor = c;
    if (l && ![l.textColor isEqual:c]) l.textColor = c;
}

static void RemoveTab26(UITabBar *tb) {
    UIView *c = [tb viewWithTag:TAB_TAG];
    if (!c) return;
    [c removeFromSuperview];
    for (UIView *s in tb.subviews) Unmask(s);
}
static void LayoutTab26(UITabBar *tb, BOOL animated) {
    UITabBarController *tbc = TabCtl(tb);
    if (!gEnabled || !gTab26 || gInMessages || !tbc || tb.bounds.size.width < 200) { RemoveTab26(tb); return; }
    gTabBar = tb;
    // which tab is which (once): Library, For You, Albums, Search
    if (!gVCLib) {
        NSArray *vcs = tbc.viewControllers;
        for (UIViewController *vc in vcs) {
            NSString *t = (vc.tabBarItem.title ?: @"").lowercaseString;
            if ([t isEqualToString:@"library"] || [t isEqualToString:@"photos"]) gVCLib = vc;
            else if ([t isEqualToString:@"albums"] || [t isEqualToString:@"collections"]) gVCCol = vc;
            else if ([t isEqualToString:@"search"]) gVCSearch = vc;
        }
        if (vcs.count == 4) { if (!gVCLib) gVCLib = vcs[0]; if (!gVCCol) gVCCol = vcs[2]; if (!gVCSearch) gVCSearch = vcs[3]; }
        if (!gVCLib && vcs.count) gVCLib = vcs[0];
    }
    // For You goes (once Photos has set its tabs up)
    // 3.7: tried again whenever Photos puts it back (a few times at most)
    static int tries; static BOOL queued;
    if (gVCLib && gVCCol && tbc.viewControllers.count > 3 && tries < 12 && !queued) {
        tries++; queued = YES;
        __weak UITabBarController *wt = tbc;
        dispatch_async(dispatch_get_main_queue(), ^{
            queued = NO;
            UITabBarController *t = wt; if (!t) return;
            NSMutableArray *keep = [NSMutableArray array];
            for (UIViewController *vc in t.viewControllers) if (vc == gVCLib || vc == gVCCol || vc == gVCSearch) [keep addObject:vc];
            if (keep.count >= 2 && keep.count < t.viewControllers.count) {
                UIViewController *sel = t.selectedViewController;
                @try { [t setViewControllers:keep animated:NO]; if ([keep containsObject:sel]) t.selectedViewController = sel; }
                @catch (NSException *e) { gTabDebug = [NSString stringWithFormat:@"remove failed: %@", e.reason]; }
            }
            // Albums -> Collections (title and the iOS 26 icon)
            UITabBarItem *it = gVCCol.tabBarItem;
            if (![it.title isEqualToString:@"Collections"]) it.title = @"Collections";
            UIImage *im = [UIImage systemImageNamed:@"rectangle.stack"], *ims = [UIImage systemImageNamed:@"rectangle.stack.fill"];
            if (im) { it.image = im; it.selectedImage = ims ?: im; }
        });
    }
    if (gVCCol && ![gVCCol.tabBarItem.title isEqualToString:@"Collections"]) gVCCol.tabBarItem.title = @"Collections";
    // Apple's bar (and any glass drawn on it) out of sight
    for (UIView *s in tb.subviews) if (s.tag != TAB_TAG) Mask(s);
    PGPass *c = (PGPass *)[tb viewWithTag:TAB_TAG];
    if (!c) {
        c = [PGPass new]; c.tag = TAB_TAG; [tb addSubview:c];
        UILongPressGestureRecognizer *lp = [[UILongPressGestureRecognizer alloc] initWithTarget:[PGTabTarget shared] action:@selector(hover:)];
        lp.minimumPressDuration = 0.18; lp.allowableMovement = 2000; lp.cancelsTouchesInView = YES;
        [c addGestureRecognizer:lp];
    }
    if (tb.subviews.lastObject != c) [tb bringSubviewToFront:c];
    if (tb.clipsToBounds) tb.clipsToBounds = NO;
    c.frame = tb.bounds;
    CGFloat W = tb.bounds.size.width, H = tb.bounds.size.height, row = 64, side = 20;   // 4.5: 64 (iOS 26)
    CGFloat bottom = H - (tb.safeAreaInsets.bottom > 0 ? 22 : 8), y = bottom - row;
    BOOL seg = gTabSeg && LibSelected() && TabOwnsSeg();
    UIViewController *sel = tbc.selectedViewController;

    PGGlass *pill = GlassIn(c, @"tab_pill"), *sg = GlassIn(c, @"tab_search"), *segG = GlassIn(c, @"tab_seg");
    UIView *hl = nil, *shl = nil;
    for (UIView *v in c.subviews) { if ([v.accessibilityIdentifier isEqualToString:@"tab_hl"]) hl = v; if ([v.accessibilityIdentifier isEqualToString:@"tab_shl"]) shl = v; }
    if (!hl) { hl = [UIView new]; hl.accessibilityIdentifier = @"tab_hl"; hl.userInteractionEnabled = NO; hl.layer.cornerCurve = kCACornerCurveContinuous; [c insertSubview:hl aboveSubview:pill]; }
    if (!shl) { shl = [UIView new]; shl.accessibilityIdentifier = @"tab_shl"; shl.userInteractionEnabled = NO; shl.layer.cornerCurve = kCACornerCurveContinuous; [c insertSubview:shl aboveSubview:segG]; }
    UIColor *hlc = Dyn([UIColor colorWithWhite:0 alpha:0.08], [UIColor colorWithWhite:1 alpha:0.14]);
    PGLiquidLens *lens = nil;
    for (UIView *v in c.subviews) if ([v isKindOfClass:[PGLiquidLens class]]) lens = (PGLiquidLens *)v;
    if (!lens) { lens = [[PGLiquidLens alloc] initWithFrame:CGRectZero]; [c insertSubview:lens aboveSubview:pill]; }
    if (!lens.captureRoot) lens.captureRoot = c;
    hl.backgroundColor = hlc; shl.backgroundColor = hlc;
    UIButton *bLib = TabItem(c, @"tab_lib", @"photo.fill.on.rectangle.fill", @"Library", @selector(lib:));
    UIButton *bCol = TabItem(c, @"tab_col", @"rectangle.stack.fill", @"Collections", @selector(col:));
    UIButton *bSearch = TabItem(c, @"tab_srch", @"magnifyingglass", nil, @selector(search:));
    NSArray *names = @[@"Years", @"Months", @"All"];
    NSMutableArray *segBs = [NSMutableArray array];
    for (NSString *n in names) {
        UIButton *b = nil;
        for (UIView *v in c.subviews) if ([v isKindOfClass:[UIButton class]] && [v.accessibilityIdentifier isEqualToString:n]) b = (UIButton *)v;
        if (!b) {
            b = [UIButton buttonWithType:UIButtonTypeCustom]; b.accessibilityIdentifier = n;
            [b setTitle:n forState:UIControlStateNormal];
            b.titleLabel.font = [UIFont systemFontOfSize:15 weight:UIFontWeightSemibold];
            [b addTarget:[PGTabTarget shared] action:@selector(seg:) forControlEvents:UIControlEventTouchUpInside];
            [b addTarget:[PGTabTarget shared] action:@selector(touched:) forControlEvents:UIControlEventTouchDown];
            [b addTarget:[PGTabTarget shared] action:@selector(released:) forControlEvents:UIControlEventTouchUpOutside | UIControlEventTouchCancel];
            [c addSubview:b];
        }
        [b setTitleColor:GIcon() forState:UIControlStateNormal];
        [segBs addObject:b];
    }
    bCol.hidden = !gVCCol; bSearch.hidden = sg.hidden = !gVCSearch;

    CGFloat pillW = round(MIN(230, (W - side * 2 - row - 14) * 0.64));
    CGRect pillR = seg ? CGRectMake(side, y, row, row) : CGRectMake(side, y, pillW, row);
    CGRect searchR = CGRectMake(W - side - row, y, row, row);
    CGRect segR = CGRectMake(side + row + 10, y, W - side * 2 - row * 2 - 20, row);
    CGFloat half = pillW / 2;
    void (^apply)(void) = ^{
        for (UIView *gv in @[pill, sg, segG]) if (!CGAffineTransformIsIdentity(gv.transform)) gv.transform = CGAffineTransformIdentity;   // 4.7.9
        gPillR = pillR;
        SetFrame(pill, gPreShrink > 0 && !seg ? TabShrunk(pillR, gPreShrink) : pillR);
        SetFrame(sg, searchR); bSearch.frame = searchR; [bSearch viewWithTag:1].frame = bSearch.bounds;
        if (seg) {
            PlaceItem(bLib, pillR, NO);
            PlaceItem(bCol, CGRectMake(side + half, y, half, row), YES); bCol.alpha = 0;
            SetFrame(segG, segR); segG.alpha = 1;
        } else {
            PlaceItem(bLib, CGRectMake(side, y, half, row), YES);
            PlaceItem(bCol, CGRectMake(side + half, y, half, row), YES); bCol.alpha = gVCCol ? 1 : 0;
            SetFrame(segG, CGRectInset(pillR, 20, 6)); segG.alpha = 0;
        }
        // which tab is on
        UIButton *on = sel == gVCCol ? bCol : (sel == gVCLib ? bLib : nil);
        hl.alpha = (on && !seg) ? 1 : 0;
        if (on && !seg) { hl.frame = CGRectInset(on.frame, 5, 5); hl.layer.cornerRadius = hl.frame.size.height / 2; }

        TintItem(bLib, sel == gVCLib); TintItem(bCol, sel == gVCCol); TintItem(bSearch, sel == gVCSearch);
        // Years / Months / All
        UISegmentedControl *sc = (UISegmentedControl *)gSegBar;
        NSInteger cur = [sc isKindOfClass:[UISegmentedControl class]] ? sc.selectedSegmentIndex : -1;
        CGFloat sw = segR.size.width / names.count;
        UIButton *segOn = nil;
        for (NSUInteger i = 0; i < segBs.count; i++) {
            UIButton *b = segBs[i];
            CGRect br = seg ? CGRectMake(segR.origin.x + sw * i, y, sw, row) : CGRectMake(CGRectGetMidX(pillR) - 30, y, 60, row);
            b.frame = br; b.alpha = seg ? 1 : 0; b.userInteractionEnabled = seg;
            if ([sc isKindOfClass:[UISegmentedControl class]] && SegIndex(sc, names[i]) == cur) segOn = b;
        }
        shl.alpha = (seg && segOn) ? 1 : 0;
        if (segOn) { shl.frame = CGRectInset(segOn.frame, 4, 6); shl.layer.cornerRadius = shl.frame.size.height / 2; }
        // the lens rests as the highlight (the tab's, or Years / Months / All's), so a hold lifts it from there
        if (lens && !lens.lifted) {
            UIView *src = seg ? shl : hl;
            lens.frame = src.frame; lens.alpha = src.alpha; lens.restingColor = hlc; hl.alpha = 0; shl.alpha = 0;
        }
        // 4.5.2: the lens IS the highlight; while it's held or landing the old highlight stayed visible too (two blobs)
        else if (lens) { hl.alpha = 0; shl.alpha = 0; }
    };
    static int lastSeg = -1;
    BOOL segChanged = animated && lastSeg >= 0 && lastSeg != (int)seg && !lens.lifted;
    lastSeg = seg;
    if (segChanged) {
        // 4.5: iOS 26's switch. Tabs -> Years / Months / All: the pill shrinks into the Library circle (the labels
        // and Collections go first), then the Years / Months / All bar rises in from below, growing as it comes.
        // Back: they drop away below and the pill grows back out of the circle.
        NSMutableArray<UIView *> *row2 = [NSMutableArray arrayWithObjects:segG, shl, nil];
        [row2 addObjectsFromArray:segBs];
        if (lens) [row2 addObject:lens];
        // 4.7.9: by frame, not transform: a transformed glass view turned Liquid Glass's live glass flat gray
        CGRect (^low)(CGRect) = ^CGRect(CGRect r) { CGRect q = CGRectInset(r, r.size.width * 0.07, r.size.height * 0.07); q.origin.y += 26; return q; };
        NSMutableArray *oldF = [NSMutableArray array], *oldA = [NSMutableArray array];
        for (UIView *v in row2) { [oldF addObject:[NSValue valueWithCGRect:v.frame]]; [oldA addObject:@(v.alpha)]; }
        gPreShrink = 0;
        [UIView animateWithDuration:seg ? 0.4 : 0.55 delay:seg ? 0 : 0.06 usingSpringWithDamping:seg ? 0.9 : 0.76 initialSpringVelocity:0 options:UIViewAnimationOptionAllowUserInteraction | UIViewAnimationOptionBeginFromCurrentState animations:^{
            apply();
            for (UIView *v in TabShrinkViews(c)) if (![row2 containsObject:v]) v.transform = CGAffineTransformIdentity;
            [c layoutIfNeeded];
        } completion:nil];
        // the labels leave fast
        if (seg) {
            UILabel *ll = (UILabel *)[bLib viewWithTag:2], *cl = (UILabel *)[bCol viewWithTag:2];
            [ll.layer removeAllAnimations]; [bCol.layer removeAllAnimations]; [cl.layer removeAllAnimations];
            [UIView animateWithDuration:0.12 delay:0 options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionCurveEaseOut animations:^{ ll.alpha = 0; bCol.alpha = 0; } completion:nil];
        }
        NSMutableArray *newF = [NSMutableArray array], *newA = [NSMutableArray array];
        // 4.5.1: deep (the glass's own blur layers kept animating from the small frame, so the bar showed up late,
        // after its highlight)
        __block void (^deep)(CALayer *) = nil;
        // 4.7.2: only geometry / fade (removing everything also stopped the glass's own effects: flat pills)
        void (^deepRef)(CALayer *) = ^(CALayer *l) {
            for (NSString *k2 in @[@"position", @"bounds", @"bounds.size", @"bounds.origin", @"transform", @"opacity", @"cornerRadius", @"frame"]) [l removeAnimationForKey:k2];
            for (CALayer *s2 in l.sublayers) deep(s2);
        };
        deep = deepRef;
        for (UIView *v in row2) { [v layoutIfNeeded]; deep(v.layer); [newF addObject:[NSValue valueWithCGRect:v.frame]]; [newA addObject:@(v.alpha)]; }
        deep = nil;
        if (seg) {
            [UIView performWithoutAnimation:^{
                for (NSUInteger i = 0; i < row2.count; i++) { UIView *v = row2[i]; v.transform = CGAffineTransformIdentity; v.frame = low([newF[i] CGRectValue]); v.alpha = 0; [v layoutIfNeeded]; }
            }];
            [UIView animateWithDuration:0.55 delay:0.1 usingSpringWithDamping:0.72 initialSpringVelocity:0 options:UIViewAnimationOptionAllowUserInteraction | UIViewAnimationOptionBeginFromCurrentState animations:^{
                for (NSUInteger i = 0; i < row2.count; i++) { row2[i].frame = [newF[i] CGRectValue]; row2[i].alpha = [newA[i] doubleValue]; [row2[i] layoutIfNeeded]; }
            } completion:nil];
        } else {
            [UIView performWithoutAnimation:^{
                for (NSUInteger i = 0; i < row2.count; i++) { UIView *v = row2[i]; v.transform = CGAffineTransformIdentity; v.frame = [oldF[i] CGRectValue]; v.alpha = [oldA[i] doubleValue]; }
            }];
            [UIView animateWithDuration:0.2 delay:0 options:UIViewAnimationOptionAllowUserInteraction | UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionCurveEaseIn animations:^{
                for (NSUInteger i = 0; i < row2.count; i++) { row2[i].frame = low([oldF[i] CGRectValue]); row2[i].alpha = 0; [row2[i] layoutIfNeeded]; }
            } completion:^(BOOL f) {
                [UIView performWithoutAnimation:^{
                    for (NSUInteger i = 0; i < row2.count; i++) { UIView *v = row2[i]; v.transform = CGAffineTransformIdentity; v.frame = [newF[i] CGRectValue]; v.alpha = 0; }
                }];
                // what belongs in the tabs (the lens as Library / Collections' highlight) fades in where it lands
                [UIView animateWithDuration:0.22 delay:0 options:UIViewAnimationOptionAllowUserInteraction | UIViewAnimationOptionCurveEaseOut animations:^{
                    for (NSUInteger i = 0; i < row2.count; i++) row2[i].alpha = [newA[i] doubleValue];
                } completion:nil];
            }];
        }
    }
    else if (animated) [UIView animateWithDuration:0.55 delay:0 usingSpringWithDamping:0.72 initialSpringVelocity:0.6 options:UIViewAnimationOptionAllowUserInteraction | UIViewAnimationOptionBeginFromCurrentState animations:^{ apply(); [c layoutIfNeeded]; } completion:nil];
    else {
        BOOL hovering = lens.lifted;
        if (!pill.layer.animationKeys.count && !hovering) apply();
    }
    for (UIView *v in @[pill, sg, segG]) LGCompatRegister(v);
    gTabDebug = [NSString stringWithFormat:@"tabs=%lu sel=%@ seg=%d own=%d", (unsigned long)tbc.viewControllers.count, sel.tabBarItem.title, seg, TabOwnsSeg()];
}

// "Library" and the number of items at the top (the date range while scrolling), in place of Photos' date title
static NSInteger gItemCount = -1;
static void RefreshCount(void) {
    static CFTimeInterval last;
    if (gItemCount >= 0 && CACurrentMediaTime() - last < 20) return;
    last = CACurrentMediaTime();
    Class PH = NSClassFromString(@"PHAsset"); if (!PH) return;
    dispatch_async(dispatch_get_global_queue(QOS_CLASS_UTILITY, 0), ^{
        NSInteger n = -1;
        @try {
            id r = ((id (*)(id, SEL, id))objc_msgSend)(PH, NSSelectorFromString(@"fetchAssetsWithOptions:"), nil);
            if (r) n = ((NSInteger (*)(id, SEL))objc_msgSend)(r, @selector(count));
        } @catch (__unused id e) {}
        dispatch_async(dispatch_get_main_queue(), ^{ if (n >= 0) gItemCount = n; });
    });
}
static __weak UILabel *gHeadTitle, *gHeadSub;
static void RemoveHeader(void) {
    UILabel *t = gHeadTitle, *s = gHeadSub;
    [[t.superview viewWithTag:HEAD_TAG] removeFromSuperview]; [[t.superview viewWithTag:HEAD_TAG + 1] removeFromSuperview];
    Unmask(t); Unmask(s);
    gHeadTitle = nil; gHeadSub = nil;
}
static void StyleHeader26(UIWindow *w) {
    UIViewController *lib = gVCLib;
    // 3.6.1: the grid itself showing (the viewer's strip stays in the window after closing a photo, so that test was wrong)
    UITabBar *tbb = gTabBar; UITabBarController *tbc = TabCtl(tbb);
    BOOL gridUp = tbb.window == w && !tbb.hidden && tbc && !tbc.presentedViewController;
    if (!gEnabled || !gTab26 || !w || !LibSelected() || !gridUp || !lib.isViewLoaded) { RemoveHeader(); return; }
    RefreshCount();
    UILabel *title = gHeadTitle;
    if (!title.window || title.window != w) {
        title = nil;
        NSMutableArray *q = [NSMutableArray arrayWithObject:lib.view]; int n = 0;
        while (q.count && n++ < 3000) {
            UIView *v = q.firstObject; [q removeObjectAtIndex:0];
            if (v.hidden || v.alpha < 0.05 || [v isKindOfClass:[UICollectionViewCell class]] || v.tag == HEAD_TAG) continue;
            if ([v isKindOfClass:[UILabel class]] && ((UILabel *)v).text.length && ((UILabel *)v).font.pointSize >= 24) {
                CGRect r = [v convertRect:v.bounds toView:nil];
                if (r.origin.y < 230 && r.origin.x < 60) { title = (UILabel *)v; break; }
            }
            [q addObjectsFromArray:v.subviews];
        }
        if (!title) return;
        // the line under it
        UILabel *sub = nil; CGRect tr = [title convertRect:title.bounds toView:nil];
        NSMutableArray *q2 = [NSMutableArray arrayWithObject:title.superview.superview ?: title.superview]; int n2 = 0;
        while (q2.count && n2++ < 400) {
            UIView *v = q2.firstObject; [q2 removeObjectAtIndex:0];
            if (v != title && [v isKindOfClass:[UILabel class]] && v.tag != HEAD_TAG + 1) {
                CGRect r = [v convertRect:v.bounds toView:nil];
                if (r.origin.y >= CGRectGetMaxY(tr) - 6 && r.origin.y < CGRectGetMaxY(tr) + 40 && fabs(r.origin.x - tr.origin.x) < 24) { sub = (UILabel *)v; break; }
            }
            [q2 addObjectsFromArray:v.subviews];
        }
        gHeadTitle = title; gHeadSub = sub;
    }
    UILabel *sub = gHeadSub;
    Mask(title); if (sub) Mask(sub);
    UIView *host = title.superview;
    UILabel *mt = (UILabel *)[host viewWithTag:HEAD_TAG], *ms = (UILabel *)[host viewWithTag:HEAD_TAG + 1];
    if (!mt) { mt = [UILabel new]; mt.tag = HEAD_TAG; mt.text = @"Library"; mt.font = [UIFont systemFontOfSize:34 weight:UIFontWeightBold]; mt.userInteractionEnabled = NO; [host addSubview:mt]; }
    if (!ms) { ms = [UILabel new]; ms.tag = HEAD_TAG + 1; ms.font = [UIFont systemFontOfSize:17 weight:UIFontWeightSemibold]; ms.userInteractionEnabled = NO; [host addSubview:ms]; }
    mt.textColor = title.textColor ?: GIcon(); ms.textColor = mt.textColor;
    mt.layer.shadowColor = title.layer.shadowColor; mt.layer.shadowOpacity = title.layer.shadowOpacity; mt.layer.shadowRadius = title.layer.shadowRadius; mt.layer.shadowOffset = title.layer.shadowOffset;
    ms.layer.shadowColor = title.layer.shadowColor; ms.layer.shadowOpacity = title.layer.shadowOpacity; ms.layer.shadowRadius = title.layer.shadowRadius; ms.layer.shadowOffset = title.layer.shadowOffset;
    NSString *line;
    if (gTabSeg) line = title.text ?: @"";
    else if (gItemCount >= 0) { NSNumberFormatter *nf = [NSNumberFormatter new]; nf.numberStyle = NSNumberFormatterDecimalStyle; line = [NSString stringWithFormat:@"%@ Items", [nf stringFromNumber:@(gItemCount)]]; }
    else line = sub.text ?: @"";
    if (![ms.text isEqualToString:line]) ms.text = line;
    CGRect tf = title.frame;
    CGSize ts = [mt sizeThatFits:CGSizeMake(400, 60)];
    CGRect mtf = CGRectMake(tf.origin.x, CGRectGetMidY(tf) - ts.height / 2 - 4, ts.width, ts.height);
    if (!CGRectEqualToRect(mt.frame, mtf)) mt.frame = mtf;
    CGRect msf = CGRectMake(tf.origin.x, CGRectGetMaxY(mtf) - 2, 320, 22);
    if (!CGRectEqualToRect(ms.frame, msf)) ms.frame = msf;
    if (host.clipsToBounds) host.clipsToBounds = NO;
}
#pragma mark - iOS 26 search (3.9)
// Apple's search field moves out of sight at the top; a search pill sits at the bottom instead, with an X to go
// back. Keyboard up: [ search pill ][ X ] just above it. Keyboard down: [ Library / Collections ][ pill ][ X ].
// The pill mirrors Apple's field, which keeps the keyboard and does the searching.
static PGPass *gSearchRow;
static CGFloat gKbTop;   // keyboard top in screen points (0 = down)
static UISearchBar *SearchBarOf(UIViewController *vc) {
    if (!vc) return nil;
    UIViewController *top = [vc isKindOfClass:[UINavigationController class]] ? ((UINavigationController *)vc).viewControllers.firstObject : vc;
    UISearchBar *sb = top.navigationItem.searchController.searchBar;
    if (sb) return sb;
    if (!vc.isViewLoaded) return nil;
    NSMutableArray *q = [NSMutableArray arrayWithObject:vc.view]; int n = 0;
    while (q.count && n++ < 2500) { UIView *v = q.firstObject; [q removeObjectAtIndex:0];
        if ([v isKindOfClass:[UISearchBar class]]) return (UISearchBar *)v;
        if ([v isKindOfClass:[UICollectionViewCell class]] || v == gSearchRow) continue;
        [q addObjectsFromArray:v.subviews]; }
    return nil;
}
static void SearchFocus(void) {
    UISearchBar *sb = SearchBarOf(gVCSearch);
    UITextField *tf = sb.searchTextField;
    if (tf && !tf.isFirstResponder) [tf becomeFirstResponder];
}
static void SearchLayout(NSTimeInterval dur, UIViewAnimationOptions curve);
static void SearchMorphOut(void (^done)(void));
static void SearchMorphHold(UIView *tabs);
@interface PGSearchTarget : NSObject
+ (instancetype)shared;
@end
@implementation PGSearchTarget
+ (instancetype)shared { static PGSearchTarget *t; static dispatch_once_t o; dispatch_once(&o, ^{ t = [PGSearchTarget new];
    NSNotificationCenter *nc = NSNotificationCenter.defaultCenter;
    [nc addObserver:t selector:@selector(kb:) name:UIKeyboardWillChangeFrameNotification object:nil];
    [nc addObserver:t selector:@selector(kb:) name:UIKeyboardWillHideNotification object:nil];
    [nc addObserver:t selector:@selector(text:) name:UITextFieldTextDidChangeNotification object:nil];
    [nc addObserver:t selector:@selector(text:) name:UITextFieldTextDidBeginEditingNotification object:nil];
    [nc addObserver:t selector:@selector(text:) name:UITextFieldTextDidEndEditingNotification object:nil];
}); return t; }
- (void)kb:(NSNotification *)n {
    CGRect e = [n.userInfo[UIKeyboardFrameEndUserInfoKey] CGRectValue];
    CGFloat H = UIScreen.mainScreen.bounds.size.height;
    gKbTop = ([n.name isEqualToString:UIKeyboardWillHideNotification] || e.origin.y >= H - 1 || e.size.height < 10) ? 0 : e.origin.y;
    NSTimeInterval d = [n.userInfo[UIKeyboardAnimationDurationUserInfoKey] doubleValue];
    UIViewAnimationOptions cv = [n.userInfo[UIKeyboardAnimationCurveUserInfoKey] unsignedIntegerValue] << 16;
    if (gSearchRow && !gSearchHold) SearchLayout(d > 0 ? d : 0.25, cv);
}
- (void)text:(NSNotification *)n { if (gSearchRow && !gSearchHold) SearchLayout(0, 0); }
- (void)pill:(id)s { SearchFocus(); }
- (void)back:(id)s {
    UISearchBar *sb = SearchBarOf(gVCSearch);
    UITextField *tf = sb.searchTextField;
    if (tf.isFirstResponder) [tf resignFirstResponder];
    UIViewController *top = [gVCSearch isKindOfClass:[UINavigationController class]] ? ((UINavigationController *)gVCSearch).viewControllers.firstObject : gVCSearch;
    UISearchController *sc = top.navigationItem.searchController;
    @try {
        if (sb.text.length) { sb.text = @""; if ([sb.delegate respondsToSelector:@selector(searchBar:textDidChange:)]) [sb.delegate searchBar:sb textDidChange:@""]; }
        if (sc.active) sc.active = NO;
    } @catch (__unused id e) {}
    // 3.9.3: the left circle grows back into Library / Collections and the pill shrinks into the search circle
    gSearchLeaving = YES;
    [[PGTabTarget shared] go:gSearchPrev ?: gVCLib];
    SearchMorphOut(^{ gSearchLeaving = NO; UITabBar *tb = gTabBar; if (tb.window) SearchTick(tb.window); });
}
// hold the left circle: the whole tab bar comes back and the lens hovers Library / Collections
- (void)hold:(UILongPressGestureRecognizer *)g {
    UITabBar *tb = gTabBar; UIView *c = [tb viewWithTag:TAB_TAG];
    if (!c) return;
    if (g.state == UIGestureRecognizerStateBegan) {
        gSearchHold = YES;
        UISearchBar *sb = SearchBarOf(gVCSearch); if (sb.searchTextField.isFirstResponder) [sb.searchTextField resignFirstResponder];
        // 4.0.3: the search row turns back into the tab bar (left circle grows into the tabs, the pill shrinks
        // into the search circle) and the real tabs take over at the end, instead of a crossfade
        SearchMorphHold(c);
    }
    [[PGTabTarget shared] hoverIn:c at:[g locationInView:c] state:g.state];
    if (g.state >= UIGestureRecognizerStateEnded) {
        gSearchHold = NO;
        if (gSearchRow) gSearchRow.alpha = 1;
        if (tb.window) SearchTick(tb.window);
    }
}
@end

static UIView *SearchPart(NSString *ident, Class cls) {
    for (UIView *v in gSearchRow.subviews) if ([v.accessibilityIdentifier isEqualToString:ident]) return v;
    UIView *v = [cls new]; v.accessibilityIdentifier = ident;
    [gSearchRow addSubview:v];
    return v;
}
static UIImageView *SearchIcon(UIView *in, NSString *sym, CGFloat pt) {
    UIImageView *iv = [in viewWithTag:7];
    if (!iv) { iv = [UIImageView new]; iv.tag = 7; iv.contentMode = UIViewContentModeCenter; iv.userInteractionEnabled = NO; [in addSubview:iv]; }
    UIImage *im = [[UIImage systemImageNamed:sym withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:pt weight:UIImageSymbolWeightSemibold]] imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate];
    if (iv.image != im) iv.image = im;
    iv.tintColor = GIcon();
    return iv;
}
static void SearchLayout(NSTimeInterval dur, UIViewAnimationOptions curve) {
    PGPass *row = gSearchRow; UITabBar *tb = gTabBar; UIWindow *w = row.window;
    if (!row || !tb || !w) return;
    UISearchBar *sb = SearchBarOf(gVCSearch); UITextField *tf = sb.searchTextField;
    BOOL kb = gKbTop > 0;
    CGFloat W = w.bounds.size.width, D = 52;
    CGFloat side = kb ? 14 : 20;
    CGFloat tbH = tb.bounds.size.height;
    CGFloat downMid = [tb convertPoint:CGPointMake(0, tbH - (tb.safeAreaInsets.bottom > 0 ? 22 : 8) - 30) toView:w].y;
    CGFloat mid = kb ? [w convertPoint:CGPointMake(0, gKbTop) fromWindow:nil].y - 10 - D / 2 : downMid;
    PGGlass *left = (PGGlass *)SearchPart(@"s_left", [PGGlass class]);
    PGGlass *pill = (PGGlass *)SearchPart(@"s_pill", [PGGlass class]);
    PGGlass *x = (PGGlass *)SearchPart(@"s_x", [PGGlass class]);
    // 3.9.1: glass is touch-transparent by default; these are buttons
    for (PGGlass *gl in @[left, pill, x]) { LGCompatRegister(gl); gl.userInteractionEnabled = YES; if (!gl.gestureRecognizers.count) {
        SEL a = gl == x ? @selector(back:) : gl == left ? @selector(back:) : @selector(pill:);
        [gl addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:[PGSearchTarget shared] action:a]];
        if (gl == left) { UILongPressGestureRecognizer *lp = [[UILongPressGestureRecognizer alloc] initWithTarget:[PGSearchTarget shared] action:@selector(hold:)]; lp.minimumPressDuration = 0.18; lp.allowableMovement = 2000; [gl addGestureRecognizer:lp]; } } }
    UIImageView *li = SearchIcon(left, gSearchPrev == gVCCol ? @"rectangle.stack.fill" : @"photo.fill.on.rectangle.fill", 19);
    UIImageView *xi = SearchIcon(x, @"xmark", 18);
    UIImageView *mi = SearchIcon(pill, @"magnifyingglass", 16);
    li.tintColor = GIcon(); mi.tintColor = GIcon(); xi.tintColor = GIcon();
    UILabel *lab = [pill viewWithTag:8];
    if (!lab) { lab = [UILabel new]; lab.tag = 8; lab.userInteractionEnabled = NO; lab.font = [UIFont systemFontOfSize:17]; [pill addSubview:lab]; }
    UIView *caret = [pill viewWithTag:9];
    if (!caret) {
        caret = [UIView new]; caret.tag = 9; caret.userInteractionEnabled = NO; caret.backgroundColor = UIColor.systemBlueColor; caret.layer.cornerRadius = 1;
        CABasicAnimation *bl = [CABasicAnimation animationWithKeyPath:@"opacity"];
        bl.fromValue = @1; bl.toValue = @0; bl.duration = 0.5; bl.autoreverses = YES; bl.repeatCount = HUGE_VALF;
        bl.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];
        [caret.layer addAnimation:bl forKey:@"blink"]; caret.layer.speed = 1;
        [pill addSubview:caret];
    }
    if (![caret.layer animationForKey:@"blink"]) {
        CABasicAnimation *bl = [CABasicAnimation animationWithKeyPath:@"opacity"];
        bl.fromValue = @1; bl.toValue = @0; bl.duration = 0.5; bl.autoreverses = YES; bl.repeatCount = HUGE_VALF;
        [caret.layer addAnimation:bl forKey:@"blink"];
    }
    NSString *t = tf.text ?: @"";
    lab.text = t.length ? t : @"Search your library...";
    lab.textColor = t.length ? GIcon() : [UIColor secondaryLabelColor];
    BOOL editing = tf.isFirstResponder;
    void (^place)(void) = ^{
        CGFloat xX = W - side - D;
        left.alpha = kb ? 0 : 1; x.alpha = 1;   // 4.0.2: the X comes back (the grow-in animation started it at 0 and nothing reset it)
        CGRect lr = CGRectMake(side, mid - D / 2, D, D);
        CGFloat px = kb ? side : CGRectGetMaxX(lr) + 10;
        SetFrame(left, lr);
        SetFrame(pill, CGRectMake(px, mid - D / 2, xX - 10 - px, D));
        SetFrame(x, CGRectMake(xX, mid - D / 2, D, D));
        li.frame = left.bounds; xi.frame = x.bounds;
        mi.frame = CGRectMake(12, 0, 24, D);
        CGFloat lx = 42, lw = pill.bounds.size.width - lx - 14;
        CGFloat tw = t.length ? MIN(lw, ceil([lab sizeThatFits:CGSizeMake(lw, D)].width)) : 0;
        lab.frame = CGRectMake(lx, 0, lw, D);
        caret.frame = CGRectMake(lx + tw + (t.length ? 1 : -1), (D - 22) / 2, 2, 22);
        caret.hidden = !editing;
    };
    if (dur > 0 && curve == 0) [UIView animateWithDuration:dur delay:0 usingSpringWithDamping:0.78 initialSpringVelocity:0 options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction animations:place completion:nil];
    else if (dur > 0) [UIView animateWithDuration:dur delay:0 options:curve | UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction animations:place completion:nil];
    else place();
}
// where the tab bar's pill and search circle are, in the window
static BOOL TabRects(CGRect *pillR, CGRect *searchR) {
    UITabBar *tb = gTabBar; UIView *c = [tb viewWithTag:TAB_TAG]; UIWindow *w = tb.window;
    UIView *p = nil, *sg = nil;
    for (UIView *v in c.subviews) { if ([v.accessibilityIdentifier isEqualToString:@"tab_pill"]) p = v; if ([v.accessibilityIdentifier isEqualToString:@"tab_search"]) sg = v; }
    if (!p || !sg || !w) return NO;
    // the pill as it sits in Library / Collections (not the Years / Months / All circle)
    CGRect pr = [c convertRect:p.frame toView:w];
    CGFloat W = tb.bounds.size.width, side = 20, row = 60;
    CGFloat pillW = round(MIN(230, (W - side * 2 - row - 14) * 0.64));
    pr.size.width = MAX(pr.size.width, pillW);
    *pillR = pr; *searchR = [c convertRect:sg.frame toView:w];
    return YES;
}
static void SearchSeed(void) {
    CGRect pr, sr; if (!TabRects(&pr, &sr)) return;
    UIView *left = nil, *pill = nil, *x = nil;
    for (UIView *v in gSearchRow.subviews) { NSString *i = v.accessibilityIdentifier; if ([i isEqualToString:@"s_left"]) left = v; else if ([i isEqualToString:@"s_pill"]) pill = v; else if ([i isEqualToString:@"s_x"]) x = v; }
    SetFrame(left, pr); SetFrame(pill, sr); SetFrame(x, sr); x.alpha = 0;
    [left viewWithTag:7].frame = left.bounds; [x viewWithTag:7].frame = x.bounds;
}
static void SearchMorphOut(void (^done)(void)) {
    CGRect pr, sr;
    if (!gSearchRow || !TabRects(&pr, &sr)) { if (done) done(); return; }
    UIView *left = nil, *pill = nil, *x = nil;
    for (UIView *v in gSearchRow.subviews) { NSString *i = v.accessibilityIdentifier; if ([i isEqualToString:@"s_left"]) left = v; else if ([i isEqualToString:@"s_pill"]) pill = v; else if ([i isEqualToString:@"s_x"]) x = v; }
    for (UIView *v in pill.subviews) if (v.tag == 8 || v.tag == 9) v.hidden = YES;
    // 4.4.1: the same morph as holding the search row: the left circle grows into the tab pill while the real
    // tabs (Library, Collections, their highlight) fade in over it (it used to show just the circle's icon and
    // then pop the tabs in at the end)
    UITabBar *tb0 = gTabBar; UIView *c0 = [tb0 viewWithTag:TAB_TAG];
    c0.alpha = 0;
    [UIView animateWithDuration:0.42 delay:0 usingSpringWithDamping:0.82 initialSpringVelocity:0 options:UIViewAnimationOptionBeginFromCurrentState animations:^{
        SetFrame(left, pr); left.alpha = 1; [left viewWithTag:7].frame = left.bounds;
        SetFrame(pill, sr); [pill viewWithTag:7].frame = pill.bounds;
        SetFrame(x, sr); x.alpha = 0;
    } completion:nil];
    UIView *row = gSearchRow;
    [UIView animateWithDuration:0.22 delay:0.16 options:UIViewAnimationOptionCurveEaseOut animations:^{
        c0.alpha = 1; row.alpha = 0;
    } completion:^(BOOL f) {
        UITabBar *tb = gTabBar; UIView *c = [tb viewWithTag:TAB_TAG];
        c.alpha = 1;
        if (gSearchRow == row) { [gSearchRow removeFromSuperview]; gSearchRow = nil; }
        if (done) done();
    }];
}
static void SearchMorphHold(UIView *tabs) {
    CGRect pr, sr;
    if (!gSearchRow || !TabRects(&pr, &sr)) { tabs.alpha = 1; gSearchRow.alpha = 0; return; }
    UIView *left = nil, *pill = nil, *x = nil;
    for (UIView *v in gSearchRow.subviews) { NSString *i = v.accessibilityIdentifier; if ([i isEqualToString:@"s_left"]) left = v; else if ([i isEqualToString:@"s_pill"]) pill = v; else if ([i isEqualToString:@"s_x"]) x = v; }
    for (UIView *v in pill.subviews) if (v.tag == 8 || v.tag == 9) v.hidden = YES;
    tabs.alpha = 0;
    [UIView animateWithDuration:0.38 delay:0 usingSpringWithDamping:0.82 initialSpringVelocity:0 options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction animations:^{
        SetFrame(left, pr); left.alpha = 1; [left viewWithTag:7].frame = left.bounds;
        SetFrame(pill, sr); [pill viewWithTag:7].frame = pill.bounds;
        SetFrame(x, sr); x.alpha = 0;
    } completion:nil];
    // the real tabs (and the lens) fade in over the morph as it lands
    [UIView animateWithDuration:0.2 delay:0.16 options:UIViewAnimationOptionCurveEaseOut | UIViewAnimationOptionAllowUserInteraction animations:^{
        tabs.alpha = 1; gSearchRow.alpha = 0;
    } completion:^(BOOL f) {
        for (UIView *v in pill.subviews) if (v.tag == 8 || v.tag == 9) v.hidden = NO;
    }];
}
static void SearchTick(UIWindow *w) {
    if (gSearchLeaving || gSearchHold) return;
    UITabBar *tb = gTabBar; UITabBarController *tbc = TabCtl(tb);
    UIView *c = [tb viewWithTag:TAB_TAG];
    UINavigationController *nav = [gVCSearch isKindOfClass:[UINavigationController class]] ? (UINavigationController *)gVCSearch : nil;
    BOOL on = gEnabled && gTab26 && tbc && gVCSearch && tbc.selectedViewController == gVCSearch && w && tb.window == w
              && !tbc.presentedViewController && !tb.hidden && tb.alpha > 0.01 && (!nav || nav.viewControllers.count <= 1);
    UISearchBar *sb = gVCSearch ? SearchBarOf(gVCSearch) : nil;
    if (!on) {
        if (gSearchRow) { [gSearchRow removeFromSuperview]; gSearchRow = nil; }
        if (c && c.alpha < 1) c.alpha = 1;
        if (sb && objc_getAssociatedObject(sb, kMasked)) { Unmask(sb); sb.userInteractionEnabled = YES; }
        gSearchArriving = NO;
        return;
    }
    [PGSearchTarget shared];
    if (!gSearchRow || gSearchRow.window != w) {
        [gSearchRow removeFromSuperview];
        gSearchRow = [PGPass new]; gSearchRow.tag = TAB_TAG + 7;
        [w addSubview:gSearchRow];
    }
    if (w.subviews.lastObject != gSearchRow) [w bringSubviewToFront:gSearchRow];
    gSearchRow.frame = w.bounds;
    if (c && c.alpha != 0) c.alpha = 0;   // the tab bar steps aside (its hit test still swallows Apple's buttons)
    if (sb) { Mask(sb); sb.userInteractionEnabled = NO; }   // Apple's field: out of sight (and out of reach), still doing the work
    if (gSearchArriving) {
        // 3.9.3: the search circle grows into the pill, the tab pill shrinks into the left circle
        gSearchArriving = NO;
        SearchLayout(0, 0); SearchSeed();
        SearchLayout(0.5, 0);
        return;
    }
    BOOL busy = NO;
    for (UIView *v in gSearchRow.subviews) if (v.layer.animationKeys.count) busy = YES;
    if (!busy) SearchLayout(0, 0);
}

static void TabTick(UIWindow *w) {
    if (gLGCompatOn && LGPresentNya() && !LGPresentLA()) gLGCompatOn = NO;   // Liquid Glass loaded after us
    (void)gTabSegUntil;
    if (gTabSeg && !LibSelected()) { gTabSeg = NO; UITabBar *tb = gTabBar; if (tb) LayoutTab26(tb, YES); }
    else if (gTabBar) { UITabBar *tb = gTabBar; if (!tb.layer.animationKeys.count) LayoutTab26(tb, NO); }
    @try { SearchTick(w); } @catch (__unused id e) {}
    (void)StyleHeader26;   // 3.6.3: Photos draws its date title inside the grid (no label to swap), so it stays
    // 3.6.1: Liquid Glass leaves its glass behind buttons Apple hides (the photo viewer's Live Text button while
    // swiping): empty glass circles are faded out until something shows in them again
    if (LGPresentNya() && w) {
        static NSHashTable *faded; if (!faded) faded = [NSHashTable weakObjectsHashTable];
        NSMutableArray *q = [NSMutableArray arrayWithObject:w]; int n = 0;
        while (q.count && n++ < 2500) { UIView *v = q.firstObject; [q removeObjectAtIndex:0];
            if (v.hidden || [v isKindOfClass:[UICollectionViewCell class]] || v.tag == TAB_TAG || v.tag == BOTTOM_TAG) continue;
            if ([NSStringFromClass(v.class) isEqualToString:@"LGGlassView"] && LGIsTheirs(v)) {
                CGRect r = [v convertRect:v.bounds toView:nil];
                if (r.size.width > 8 && r.size.width < 90 && r.size.height < 90) {
                    BOOL empty = !LGHasContentAt(w, r);
                    if (empty && v.alpha != 0) { v.alpha = 0; [faded addObject:v]; }
                    else if (!empty && [faded containsObject:v]) { v.alpha = 1; [faded removeObject:v]; }
                }
                continue;
            }
            [q addObjectsFromArray:v.subviews]; }
    }
}

#pragma mark - hooks

// Recently Deleted: Delete / Recover are Apple's text buttons on our glass. The card comes out of the glass
// under the one that was tapped (picked by the sheet's own button: "Recover…" or "Delete…").
static UIView *TextModeAnchor(UIAlertController *a) {
    UIToolbar *tb = gToolbar;
    UIView *c = [tb viewWithTag:BOTTOM_TAG];
    if (!gTextMode || !tb.window || !c) return nil;
    BOOL recover = NO;
    for (UIAlertAction *x in a.actions) if (x.style != UIAlertActionStyleCancel && [x.title.lowercaseString containsString:@"recover"]) recover = YES;
    UIView *best = nil;
    for (UIBarButtonItem *it in tb.items) {
        UIView *v = KV(it, @"view"); if (!v.window) continue;
        NSString *t = [NSString stringWithFormat:@"%@ %@ %@", it.title ?: @"", it.accessibilityLabel ?: @"", v.accessibilityLabel ?: @""].lowercaseString;
        UIView *g = TextGlyph(v, 0);
        if (g) { if ([g isKindOfClass:[UILabel class]]) t = [t stringByAppendingString:((UILabel *)g).text.lowercaseString ?: @""]; }
        BOOL isRecover = [t containsString:@"recover"], isDelete = [t containsString:@"delete"];
        if (!(recover ? isRecover : isDelete)) continue;
        CGPoint cp = [v convertPoint:CGPointMake(v.bounds.size.width / 2, v.bounds.size.height / 2) toView:c];
        for (UIView *gl in c.subviews) if ([gl.accessibilityIdentifier hasPrefix:@"txt"] && !gl.hidden && CGRectContainsPoint(CGRectInset(gl.frame, -6, -6), cp)) best = gl;
        if (!best) best = v;
    }
    return best;
}
%hook UIViewController
- (void)presentViewController:(UIViewController *)vc animated:(BOOL)animated completion:(void (^)(void))completion {
    // the viewer's Delete / Recover: our card out of the button instead of the sheet
    if (gEnabled && gDeleteCardPref && [vc isKindOfClass:[UIAlertController class]] && ((UIAlertController *)vc).preferredStyle == UIAlertControllerStyleActionSheet) {
        UIView *from = nil;
        if (CACurrentMediaTime() - gTrashAt < 1.5 && gTrashButton.window) from = gTrashButton;
        else @try { from = TextModeAnchor((UIAlertController *)vc); } @catch (__unused id e) {}
        if (from) {
            gTrashAt = 0;
            BOOL shown = NO;
            @try { shown = [PGDeleteCard showFor:(UIAlertController *)vc from:from]; } @catch (__unused id e) {}
            if (shown) { if (completion) completion(); return; }
        }
    }
    %orig;
}
%end

%hook UIToolbar
- (void)setHidden:(BOOL)h {
    %orig;
    if (h) gWasSelect = NO;
}
- (void)didMoveToWindow {
    %orig;
    if (!self.window) gWasSelect = NO;
}
- (void)layoutSubviews {
    %orig;
    if (objc_getAssociatedObject(self, kBusy)) return;
    objc_setAssociatedObject(self, kBusy, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    @try { LayoutBottom(self); if ([self viewWithTag:BOTTOM_TAG] && ![self viewWithTag:BOTTOM_TAG].hidden) StartLink(); } @catch (__unused id e) {}
    objc_setAssociatedObject(self, kBusy, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}
// Our player capsule floats above the toolbar, outside its bounds.
- (UIView *)hitTest:(CGPoint)p withEvent:(UIEvent *)e {
    UIView *c = [self viewWithTag:BOTTOM_TAG];
    if (c && !c.hidden && self.alpha > 0.01 && !self.hidden) {
        UIView *h = [c hitTest:[self convertPoint:p toView:c] withEvent:e];
        if (h) return h;
    }
    return %orig;
}
%end

%group SegCtl
%hook _PXCuratedLibraryZoomLevelSegmentedControl
// Styled the moment it lays out, so it never shows full size first.
- (void)layoutSubviews {
    %orig;
    @try { StyleSegBar(self); } @catch (__unused id e) {}
}
- (void)didMoveToWindow {
    %orig;
    if (self.window) { @try { StyleSegBar(self); } @catch (__unused id e) {} }
}
%end
%end

%group SegScroll
%hook _PXUIScrollView
// Scroll up: the Years/Months/Days bar hides. Scroll down: it bounces back.
- (void)setContentOffset:(CGPoint)o {
    CGFloat before = self.contentOffset.y;
    %orig;
    UIView *bar = gSegBar;
    if (!gEnabled || !bar || bar.window != self.window || self.bounds.size.height < 400) return;
    if (!(self.isDragging || self.isDecelerating)) return;
    static CGFloat run;
    CGFloat dy = o.y - before;
    if ((dy > 0) != (run > 0)) run = 0;
    run += dy;
    CGFloat maxY = self.contentSize.height - self.bounds.size.height + self.adjustedContentInset.bottom;
    if (TabOwnsSeg()) { TabScrolled(run, o.y >= maxY - 30 && dy > 0, o.y >= maxY - 160); return; }
    if (o.y >= maxY - 30) { SetSegShown(YES, YES); return; }
    if (run > 24) SetSegShown(YES, YES);
    else if (run < -24) SetSegShown(NO, YES);
}
%end
%end

%group Overlay
%hook PXCuratedLibraryOverlayButton
- (void)layoutSubviews {
    %orig;
    @try { StyleOverlayButton(self); } @catch (__unused id e) {}
}
// Easier to hit: a little extra touch area around each button.
- (BOOL)pointInside:(CGPoint)p withEvent:(UIEvent *)e {
    if (gEnabled && gTopBar) {
        CGRect r = CGRectInset(self.bounds, -10, -8);
        r.origin.x -= OVL_SHIFT; r.size.width += OVL_SHIFT;   // the glass reaches further left
        if (CGRectContainsPoint(r, p)) return YES;
    }
    return %orig;
}
%end
%end

%group Scrubber
%hook PUTilingView
// Round thumbnails the moment they're laid out (only the small strip, not the big photo).
- (void)layoutSubviews {
    %orig;
    CGFloat H = self.bounds.size.height;
    if (!gEnabled || H < 12 || H > 130) return;
    for (UIView *a in self.subviews) {
        NSArray *list = [@[a] arrayByAddingObjectsFromArray:a.subviews];
        for (UIView *v in list) {
            if (!([v isKindOfClass:[UIImageView class]] || [NSStringFromClass([v class]) containsString:@"FilmstripWrapper"])) continue;
            if (v.bounds.size.height < H * 0.5) continue;
            if (v.layer.cornerRadius != 6) { v.layer.cornerRadius = 6; if (@available(iOS 13.0, *)) v.layer.cornerCurve = kCACornerCurveContinuous; }
            if (!v.layer.masksToBounds) v.layer.masksToBounds = YES;
        }
    }
}
%end
%hook PUScrubberView
// iOS 26 look: a video stays one thumbnail in the strip instead of spreading
// into frames (our glass slider does the scrubbing).
- (long long)_expandedItemType {
    if (gEnabled && gPlayer) return 0;
    return %orig;
}
%end
%end

%hook UITabBar
- (void)layoutSubviews {
    %orig;
    if (gInMessages) return;
    @try { LayoutTab26(self, NO); } @catch (__unused id e) {}
}
- (UIView *)hitTest:(CGPoint)p withEvent:(UIEvent *)e {
    UIView *c = [self viewWithTag:TAB_TAG];
    if (c && !c.hidden && !self.hidden && self.alpha > 0.01) {
        UIView *h = [c hitTest:[self convertPoint:p toView:c] withEvent:e];
        if (h) return h;
        if (CGRectContainsPoint(self.bounds, p)) return nil;   // Apple's own buttons are under ours: never pressed
    }
    return %orig;
}
%end

%hook UINavigationBar
- (void)layoutSubviews {
    %orig;
    if (objc_getAssociatedObject(self, kBusy)) return;
    objc_setAssociatedObject(self, kBusy, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    @try { LayoutTop(self); } @catch (__unused id e) {}
    objc_setAssociatedObject(self, kBusy, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}
%end

static void InitOverlay(void) {
    static BOOL done; if (done) return; done = YES;
    %init(Overlay);
    if (objc_getClass("_PXUIScrollView")) %init(SegScroll);
    if (objc_getClass("_PXCuratedLibraryZoomLevelSegmentedControl")) %init(SegCtl);
}
static void InitScrubber(void) { static BOOL done; if (done) return; done = YES; %init(Scrubber); }
static void InitMain(void) { static BOOL done; if (done) return; done = YES; %init; }

#include "../shared/NanoSettings.h"

// 4.8.1: LiquidAss has its own tab bar lens, which reads the tab bar's buttons every frame. Photos26 draws its own
// tab bar, and LiquidAss's lens sent a message to our view that it doesn't answer: Photos crashed at launch. Photos is
// added to LiquidAss's own "TabBar.Exclusions" list (in Photos only, while our tab bar is on), so its lens stays out.
#include <dlfcn.h>
#include <mach-o/dyld.h>
static id (*oLGPref)(NSString *key);
static id hLGPref(NSString *key) {
    id v = oLGPref ? oLGPref(key) : nil;
    if (gTab26 && gEnabled && [key isKindOfClass:[NSString class]] && [key isEqualToString:@"TabBar.Exclusions"]) {
        NSString *list = [v isKindOfClass:[NSString class]] ? v : @"TikTok\ncom.zhiliaoapp.musically";   // their default
        if ([list rangeOfString:@"com.apple.mobileslideshow"].location == NSNotFound)
            list = [list stringByAppendingString:@"\ncom.apple.mobileslideshow\nMobileSlideShow\nPhotos"];
        return list;
    }
    return v;
}
static void HookLiquidAssTabBar(void) {
    static BOOL done; if (done) return;
    void *sym = dlsym(RTLD_DEFAULT, "LGGlassPreferenceValue");
    if (!sym) return;
    done = YES;
    MSHookFunction(sym, (void *)hLGPref, (void **)&oLGPref);
}
static void LAImageAdded(const struct mach_header *mh, intptr_t slide) { (void)mh; (void)slide; HookLiquidAssTabBar(); }

%ctor {
    NSString *bid = [[NSBundle mainBundle] bundleIdentifier];
    if ([bid isEqualToString:@"com.apple.Preferences"]) { StartNanoSettings(); return; }
    if ([bid isEqualToString:@"com.apple.MobileSMS"]) {
        // Messages: only the photo / video viewer (glass buttons, the glass video player, round thumbnails)
        gInMessages = YES;
        LoadPrefs();
        CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(), NULL, PrefsChanged, NOTIFY, NULL, CFNotificationSuspensionBehaviorCoalesce);
        if (!gMessagesPref) return;
        InitMain();
        if (objc_getClass("PUScrubberView")) InitScrubber();
        dispatch_async(dispatch_get_main_queue(), ^{
            __block int tries = 0;
            [NSTimer scheduledTimerWithTimeInterval:1.0 repeats:YES block:^(NSTimer *tm) {
                if (objc_getClass("PUScrubberView")) { InitScrubber(); [tm invalidate]; }
                else if (++tries > 600) [tm invalidate];
            }];
        });
        return;
    }
    if ([bid isEqualToString:@"com.apple.camera"] || [bid hasPrefix:@"com.apple.camera."]) {
        // Camera (and the camera from the lock screen): only its photo / video viewer, which is Photos' own.
        // The same "viewer only" mode as Messages, so the camera itself is never touched.
        gInMessages = YES; gInCamera = YES;
        LoadPrefs();
        CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(), NULL, PrefsChanged, NOTIFY, NULL, CFNotificationSuspensionBehaviorCoalesce);
        if (!gCameraPref) return;
        InitMain();
        if (objc_getClass("PUScrubberView")) InitScrubber();
        dispatch_async(dispatch_get_main_queue(), ^{
            __block int tries = 0;
            [NSTimer scheduledTimerWithTimeInterval:1.0 repeats:YES block:^(NSTimer *tm) {
                if (objc_getClass("PUScrubberView")) { InitScrubber(); [tm invalidate]; }
                else if (++tries > 600) [tm invalidate];
            }];
        });
        return;
    }
    if (![bid isEqualToString:@"com.apple.mobileslideshow"]) return;
    LoadPrefs();
    HookLiquidAssTabBar();
    _dyld_register_func_for_add_image(LAImageAdded);   // LiquidAss may load after us
    CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(), NULL, PrefsChanged, NOTIFY, NULL, CFNotificationSuspensionBehaviorCoalesce);
    InitMain();
    // The grid's top buttons live outside the bars: check them a few times a second.
    dispatch_async(dispatch_get_main_queue(), ^{
        [NSTimer scheduledTimerWithTimeInterval:0.25 repeats:YES block:^(NSTimer *tm) {
            if (UIApplication.sharedApplication.applicationState != UIApplicationStateActive) return;
            UIWindow *key = nil;
            for (UIScene *s in UIApplication.sharedApplication.connectedScenes)
                if ([s isKindOfClass:[UIWindowScene class]]) for (UIWindow *w in ((UIWindowScene *)s).windows) if (w.isKeyWindow) key = w;
            @try { StyleGridTop(key); StyleSegments(key); TabTick(key); } @catch (__unused id e) {}
        }];
    });
    // Photos' own classes load late on a cold start (right after a reboot it's
    // slower than 1.5s), so keep checking until both are there.
    if (objc_getClass("PXCuratedLibraryOverlayButton")) InitOverlay();
    if (objc_getClass("PUScrubberView")) InitScrubber();
    dispatch_async(dispatch_get_main_queue(), ^{
        __block int tries = 0;
        [NSTimer scheduledTimerWithTimeInterval:0.3 repeats:YES block:^(NSTimer *tm) {
            static BOOL ovl, scr;
            if (!ovl && objc_getClass("PXCuratedLibraryOverlayButton")) { InitOverlay(); ovl = YES; }
            if (!scr && objc_getClass("PUScrubberView")) { InitScrubber(); scr = YES; }
            if ((ovl && scr) || ++tries > 400) [tm invalidate];
        }];
    });
}
