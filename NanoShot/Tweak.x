// NanoShot — SpringBoard takes a screenshot of the whole display when the "capture" notification arrives,
// writes it to /var/mobile/Library/NanoShot/shot.png and posts "done". For testing tweaks over SSH.
#import <UIKit/UIKit.h>
#import <notify.h>

extern UIImage *_UICreateScreenUIImage(void) NS_RETURNS_RETAINED;

static void Capture(void) {
    @autoreleasepool {
        NSString *dir = @"/var/mobile/Library/NanoShot";
        [[NSFileManager defaultManager] createDirectoryAtPath:dir withIntermediateDirectories:YES attributes:nil error:nil];
        UIImage *img = nil;
        @try { img = _UICreateScreenUIImage(); } @catch (__unused id e) {}
        NSData *png = img ? UIImagePNGRepresentation(img) : nil;
        if (png) [png writeToFile:[dir stringByAppendingPathComponent:@"shot.png"] atomically:YES];
        else [@"capture failed" writeToFile:[dir stringByAppendingPathComponent:@"error.txt"] atomically:YES encoding:NSUTF8StringEncoding error:nil];
        notify_post("com.nano.nanoshot.done");
    }
}

%ctor {
    int token;
    notify_register_dispatch("com.nano.nanoshot.capture", &token, dispatch_get_main_queue(), ^(int t) { Capture(); });
}
