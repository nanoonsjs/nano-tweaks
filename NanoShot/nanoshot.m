// nanoshot — asks SpringBoard (NanoShot) for a screenshot and waits for it. Prints the file's path.
#import <Foundation/Foundation.h>
#import <notify.h>
#include <stdio.h>

int main(int argc, char *argv[]) {
    @autoreleasepool {
        NSString *path = @"/var/mobile/Library/NanoShot/shot.png";
        NSDate *before = [[[NSFileManager defaultManager] attributesOfItemAtPath:path error:nil] fileModificationDate];
        int token; uint64_t state = 0;
        notify_register_check("com.nano.nanoshot.done", &token);
        notify_post("com.nano.nanoshot.capture");
        for (int i = 0; i < 60; i++) {   // up to 6 s
            usleep(100000);
            int changed = 0; notify_check(token, &changed);
            NSDate *now = [[[NSFileManager defaultManager] attributesOfItemAtPath:path error:nil] fileModificationDate];
            if (now && (!before || [now compare:before] == NSOrderedDescending)) { printf("%s\n", path.UTF8String); return 0; }
            (void)changed; (void)state;
        }
        fprintf(stderr, "no screenshot (is NanoShot installed and SpringBoard resprung?)\n");
        return 1;
    }
}
