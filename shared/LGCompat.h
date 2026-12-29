// LGCompat.h - get along with the Liquid (Gl)ass tweak ("LiquidAss" by dylv / WinsAviation).
//
// LiquidAss puts its own glass (LGButtonView, LGLiveBackdropView, ...) behind bar buttons in every app.
// Where one of our tweaks already draws its own glass, the two stack up. With compatibility on (default),
// our glass steps aside wherever LiquidAss already draws, so LiquidAss's buttons show. With it off, ours
// shows and LiquidAss's glass under it is hidden. Nothing happens when LiquidAss isn't installed.
//
// Use: LGCompatRegister(glassView) for each glass view we draw (the glass itself, not the button), and set gLGCompatOn from the prefs.
#pragma once
#define NANO_LGCOMPAT 1
#import <UIKit/UIKit.h>
#import <objc/runtime.h>

static BOOL gLGCompatOn = YES;
static NSHashTable *gLGOurs;      // our glass views (weak)
static NSHashTable *gLGHidden;    // LiquidAss views we hid (weak), so they come back if compat is turned off
static NSHashTable *gLGKeepHidden; // LiquidAss views that must stay hidden (our own glass chosen there)
static dispatch_source_t gLGTimer;   // a plain timer, so no class names clash between our tweaks

// LiquidAss (dylv) or Liquid Glass (nya.lol): either one, or both, can be installed
static BOOL LGPresentLA(void) {
    static int v = -1;
    if (v < 0) v = (NSClassFromString(@"LGButtonView") || NSClassFromString(@"LGLiveBackdropView")) ? 1 : 0;
    return v == 1;
}
static BOOL LGPresentNya(void) {
    static int v = -1;
    if (v < 0) { Class c = NSClassFromString(@"LGGlassView"); v = (c && NSClassFromString(@"LGSharedGlass") && [c instancesRespondToSelector:NSSelectorFromString(@"setCornerRadius:")]) ? 1 : 0; }
    return v == 1;
}
static BOOL LGPresent(void) { return LGPresentLA() || LGPresentNya(); }
static BOOL LGIsTheirs(UIView *v) {
    if ([v.accessibilityIdentifier isEqualToString:@"nano.glass"]) return NO;   // their glass class, but placed by us
    NSString *n = NSStringFromClass(v.class);
    if ([n isEqualToString:@"LGGlassView"]) return YES;   // Liquid Glass (nya.lol): every glass it draws is one of these
    return [n hasPrefix:@"LG"] && ([n hasSuffix:@"ButtonView"] || [n hasSuffix:@"BackdropView"] || [n hasSuffix:@"PhysicsView"] || [n hasSuffix:@"PillView"] || [n hasSuffix:@"BlurView"]);
}
// if their view wraps the button's icon or title, it isn't just glass: leave it and look inside it instead
static BOOL LGHoldsContent(UIView *v) {
    NSMutableArray *q = [v.subviews mutableCopy]; int n = 0;
    while (q.count && n++ < 80) {
        UIView *x = q.firstObject; [q removeObjectAtIndex:0];
        if (LGIsTheirs(x)) continue;
        if (([x isKindOfClass:[UILabel class]] && ((UILabel *)x).text.length) || ([x isKindOfClass:[UIImageView class]] && ((UIImageView *)x).image && x.bounds.size.width < 60)) return YES;
        [q addObjectsFromArray:x.subviews];
    }
    return NO;
}
static void LGSetHidden(UIView *v, BOOL hide) {
    if (hide) {
        if (!gLGHidden) gLGHidden = [NSHashTable weakObjectsHashTable];
        if (v.alpha != 0) v.alpha = 0;
        if (!v.hidden) v.hidden = YES;
        [gLGHidden addObject:v];
    } else if ([gLGHidden containsObject:v]) {
        v.hidden = NO; v.alpha = 1;
        [gLGHidden removeObject:v];
    }
}
// our own glass, hidden with an empty mask (our code keeps setting alpha/hidden, a mask it leaves alone)
static void LGOursHidden(UIView *g, BOOL hide) {
    BOOL masked = [g.layer.mask.name isEqualToString:@"lg.ours"];
    if (hide && !masked) { CALayer *m = [CALayer layer]; m.name = @"lg.ours"; g.layer.mask = m; }
    if (!hide && masked) g.layer.mask = nil;
}
// actually on screen: nothing above it hidden or faded out (LiquidAss keeps glass on bars that aren't shown)
static BOOL LGVisible(UIView *v) {
    if (!v.window) return NO;
    for (UIView *x = v; x && x != v.window; x = x.superview) {
        if (x.hidden || x.alpha < 0.02 || x.layer.opacity < 0.02) return NO;
        if (x.layer.mask && x.layer.mask.bounds.size.width < 1) return NO;
    }
    return YES;
}
// LiquidAss glass views sitting on our glass view g
static NSArray *LGTheirsOn(UIView *g) {
    NSMutableArray *out = [NSMutableArray array];
    CGRect R = [g convertRect:g.bounds toView:nil];
    if (R.size.width < 8 || R.size.height < 8) return out;
    // look around our view: up to 4 levels up (a bar or its button stack), then down through that
    UIView *root = g;
    for (int i = 0; i < 4 && root.superview && root.superview != g.window; i++) root = root.superview;
    NSMutableArray *q = [NSMutableArray arrayWithObject:root];
    int n = 0;
    while (q.count && n++ < 500) {
        UIView *v = q.firstObject; [q removeObjectAtIndex:0];
        if (v == g) continue;
        if (LGIsTheirs(v) && !LGHoldsContent(v)) {
            if (![gLGHidden containsObject:v] && !LGVisible(v)) continue;   // ones we hid ourselves still count
            CGRect L = [v convertRect:v.bounds toView:nil];
            CGRect I = CGRectIntersection(L, R);
            CGFloat la = L.size.width * L.size.height, ia = CGRectIsNull(I) ? 0 : I.size.width * I.size.height;
            // theirs sits on ours: mostly inside it and not much bigger than it (a whole-bar backdrop is left alone)
            if (la > 0 && ia / la > 0.45 && la < R.size.width * R.size.height * 3.0) [out addObject:v];
            continue;
        }
        [q addObjectsFromArray:v.subviews];
    }
    return out;
}
// Liquid Glass (nya.lol) leaves its glass behind bar buttons that are hidden (a button one of our tweaks took
// away, like Music's old Edit button): an empty glass circle. Those are faded out until a button shows again.
static NSHashTable *gLGEmpty;
static BOOL gLGNyaHideBars;   // a tweak that draws its own glass on the top bars (MusicPill): all of theirs there goes
static BOOL gLGNyaHideEdges;  // their iOS 26 scroll-edge blur bands (top / bottom of the screen) go too (Messages26)
static NSHashTable *gLGKeep;  // buttons that keep THEIR glass even then (Messages26's FaceTime button)
static void LGKeepTheirs(UIView *v) { if (!v) return; if (!gLGKeep) gLGKeep = [NSHashTable weakObjectsHashTable]; [gLGKeep addObject:v]; }
static BOOL LGKeptAt(CGRect R) {
    CGPoint c = CGPointMake(CGRectGetMidX(R), CGRectGetMidY(R));
    for (UIView *k in [gLGKeep allObjects]) {
        if (!k.window || k.hidden) continue;
        if (CGRectContainsPoint(CGRectInset([k convertRect:k.bounds toView:nil], -8, -8), c)) return YES;
    }
    return NO;
}
static BOOL LGHasContentAt(UIView *root, CGRect R) {
    NSMutableArray *q = [NSMutableArray arrayWithObject:root]; int n = 0;
    while (q.count && n++ < 600) {
        UIView *x = q.firstObject; [q removeObjectAtIndex:0];
        if (x.hidden || x.alpha < 0.02) continue;
        BOOL content = ([x isKindOfClass:[UILabel class]] && ((UILabel *)x).text.length) || ([x isKindOfClass:[UIImageView class]] && ((UIImageView *)x).image);
        if (content && !LGIsTheirs(x) && LGVisible(x)) {
            CGRect c = [x convertRect:x.bounds toView:nil];
            if (c.size.width > 1 && CGRectContainsPoint(CGRectInset(R, -2, -2), CGPointMake(CGRectGetMidX(c), CGRectGetMidY(c)))) return YES;
        }
        [q addObjectsFromArray:x.subviews];
    }
    return NO;
}
static void LGEmptyPass(void) {
    if (!LGPresentNya()) return;
    if (!gLGEmpty) gLGEmpty = [NSHashTable weakObjectsHashTable];
    NSMutableArray *bars = [NSMutableArray array];
    for (UIWindow *w in UIApplication.sharedApplication.windows) {
        if (w.hidden) continue;
        NSMutableArray *q = [NSMutableArray arrayWithObject:w]; int n = 0;
        while (q.count && n++ < 1500) {
            UIView *v = q.firstObject; [q removeObjectAtIndex:0];
            if ([v isKindOfClass:[UINavigationBar class]] || [v isKindOfClass:[UIToolbar class]] || (gLGNyaHideBars && [v isKindOfClass:[UISearchBar class]])) { [bars addObject:v]; continue; }
            if (v.hidden) continue;
            [q addObjectsFromArray:v.subviews];
        }
    }
    for (UIView *bar in bars) {
        NSMutableArray *q = [NSMutableArray arrayWithObject:bar]; int n = 0;
        while (q.count && n++ < 400) {
            UIView *v = q.firstObject; [q removeObjectAtIndex:0];
            if ([NSStringFromClass(v.class) isEqualToString:@"LGGlassView"] && LGIsTheirs(v)) {
                CGRect R = [v convertRect:v.bounds toView:nil];
                BOOL small = R.size.width > 4 && R.size.width < 140 && R.size.height < 70;   // a button's glass, not the bar's
                BOOL empty = !LGKeptAt(R) && ((gLGNyaHideBars && v.window && R.size.height < 70) || (small && v.window && !LGHasContentAt(bar, R)));
                if (empty) { if (v.alpha != 0) v.alpha = 0; [gLGEmpty addObject:v]; }
                else if ([gLGEmpty containsObject:v]) { v.alpha = 1; [gLGEmpty removeObject:v]; }
                continue;
            }
            [q addObjectsFromArray:v.subviews];
        }
    }
}
// Compatibility on: LiquidAss's glass wins, ours steps aside where both would be.
// Compatibility off: ours wins, LiquidAss's glass under it is hidden.
static void LGCompatPass(void) {
    LGEmptyPass();
    for (UIView *g in [gLGOurs allObjects]) {
        if (!g.window || g.hidden) { continue; }
        NSArray *theirs = LGTheirsOn(g);
        if (gLGCompatOn) {
            LGOursHidden(g, theirs.count > 0);

        } else {
            LGOursHidden(g, NO);
            for (UIView *v in theirs) LGSetHidden(v, YES);
        }
    }
    if (gLGCompatOn) for (UIView *v in [gLGHidden allObjects]) if (![gLGKeepHidden containsObject:v]) LGSetHidden(v, NO);   // give theirs back
}
// Their glass in a top bar of an app that draws its own (gLGNyaHideBars): hidden the moment it lays out, no flash
static BOOL LGInTopBar(UIView *v) {
    for (UIView *p = v.superview; p; p = p.superview)
        if ([p isKindOfClass:[UINavigationBar class]] || [p isKindOfClass:[UIToolbar class]] || [p isKindOfClass:[UISearchBar class]]) return YES;
    return NO;
}
// their glass sitting on one of ours (the same test as LGTheirsOn, from their side)
static BOOL LGOnOurs(UIView *v) {
    if (!v.window || !gLGOurs.count) return NO;
    // Photos26 4.7.4: glass inside one of ours is ours (our pills are drawn with Liquid Glass's own glass view):
    // hiding it left the Library / Collections and Years / Months / All pills flat
    for (UIView *p = v.superview; p; p = p.superview) if ([gLGOurs containsObject:p]) return NO;
    CGRect L = [v convertRect:v.bounds toView:nil];
    CGFloat la = L.size.width * L.size.height;
    if (la <= 0) return NO;
    CGFloat sumI = 0, sumR = 0; int n = 0;
    for (UIView *g in [gLGOurs allObjects]) {
        if (g.window != v.window || g.hidden) continue;
        // Photos26 4.7.8: only glass near ours in the view tree (a menu growing out of a button sat on our pill for
        // a moment and lost its glass for good)
        UIView *near = g.superview.superview ?: g.superview; BOOL kin = NO;
        for (UIView *p = v.superview; p && !kin; p = p.superview) if (p == near) kin = YES;
        if (!kin) continue;
        CGRect R = [g convertRect:g.bounds toView:nil];
        CGRect I = CGRectIntersection(L, R);
        CGFloat ia = CGRectIsNull(I) ? 0 : I.size.width * I.size.height;
        if (ia / la > 0.45 && la < R.size.width * R.size.height * 3.0) return YES;
        if (ia > R.size.width * R.size.height * 0.6) { sumI += ia; sumR += R.size.width * R.size.height; n++; }
    }
    (void)sumI; (void)sumR; (void)n;   // 4.7.7: the 4.7.6 long-pill rule also caught Liquid Glass's menus: removed
    return NO;
}
static void LGHookNyaLayout(void) {
    // Photos26 4.5.4: also with compatibility off, so their glass under ours is hidden the moment it lays out
    // (the 0.35 s pass let it show for a moment: pills drawn twice in albums and while drag-selecting)
    static BOOL done; if (done || !LGPresentNya()) return; done = YES;
    Class c = NSClassFromString(@"LGGlassView"); SEL sel = @selector(layoutSubviews);
    Method m = class_getInstanceMethod(c, sel); if (!m) return;
    IMP orig = method_getImplementation(m);
    IMP imp = imp_implementationWithBlock(^(UIView *v) {
        ((void (*)(id, SEL))orig)(v, sel);
        if (!gLGCompatOn && v.alpha != 0 && LGIsTheirs(v) && !LGHoldsContent(v)) {
            if (LGOnOurs(v)) { LGSetHidden(v, YES); return; }
            if ([gLGHidden containsObject:v]) LGSetHidden(v, NO);   // 4.7.8: no longer on ours: give it back
        }
        if (gLGNyaHideBars && LGIsTheirs(v) && v.alpha != 0 && v.bounds.size.height < 70 && LGInTopBar(v) && !LGKeptAt([v convertRect:v.bounds toView:nil])) {
            v.alpha = 0;
            if (!gLGEmpty) gLGEmpty = [NSHashTable weakObjectsHashTable];
            [gLGEmpty addObject:v];
        }
    });
    if (!class_addMethod(c, sel, imp, method_getTypeEncoding(m))) method_setImplementation(m, imp);
    // the scroll-edge blur bands
    Class e = NSClassFromString(@"LGScrollEdgeEffectView");
    Method em = e ? class_getInstanceMethod(e, sel) : NULL;
    if (em) {
        IMP eorig = method_getImplementation(em);
        IMP eimp = imp_implementationWithBlock(^(UIView *v) {
            ((void (*)(id, SEL))eorig)(v, sel);
            if (gLGNyaHideEdges && v.alpha != 0) v.alpha = 0;
        });
        if (!class_addMethod(e, sel, eimp, method_getTypeEncoding(em))) method_setImplementation(em, eimp);
    }
}
static void LGCompatStart(void) {
    LGHookNyaLayout();
    if (!LGPresent() || gLGTimer) return;
    {
        gLGTimer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, dispatch_get_main_queue());
        dispatch_source_set_timer(gLGTimer, dispatch_time(DISPATCH_TIME_NOW, 0), (uint64_t)(0.35 * NSEC_PER_SEC), (uint64_t)(0.05 * NSEC_PER_SEC));
        dispatch_source_set_event_handler(gLGTimer, ^{ @try { LGCompatPass(); } @catch (__unused id e) {} });
        dispatch_resume(gLGTimer);
    }
}
static void LGCompatRegister(UIView *v) {
    if (!v || !LGPresent()) return;
    if (!gLGOurs) gLGOurs = [NSHashTable weakObjectsHashTable];
    [gLGOurs addObject:v];
    LGCompatStart();
}
