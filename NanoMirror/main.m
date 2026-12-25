// nanomirrord: the iPhone side of NanoMirror.
// Streams the screen to the NanoMirror Mac app (H.264, JPEG if the hardware encoder isn't available),
// and plays back the Mac's clicks, keys and buttons as real touches / key presses.
// Runs as a root LaunchDaemon, so it keeps working on the Lock Screen.
//
// Wire format (both ways): [u32 length, big endian, counts the type byte][u8 type][payload]

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <CoreGraphics/CoreGraphics.h>
#import <CoreMedia/CoreMedia.h>
#import <CoreVideo/CoreVideo.h>
#import <VideoToolbox/VideoToolbox.h>
#import <IOSurface/IOSurfaceRef.h>
#import <ImageIO/ImageIO.h>
#import <Security/Security.h>
#import <objc/runtime.h>
#import <CommonCrypto/CommonHMAC.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <netinet/in.h>
#include <netinet/tcp.h>
#include <arpa/inet.h>
#include <spawn.h>
#include <dlfcn.h>
#include <mach/mach_time.h>

extern char **environ;

#pragma mark - Private API

extern void CARenderServerRenderDisplay(kern_return_t server, CFStringRef display, IOSurfaceRef surface, int x, int y);
extern CFIndex CARenderServerGetDirtyFrameCount(void *unused);

typedef struct __IOHIDEvent *IOHIDEventRef;
typedef struct __IOHIDEventSystemClient *IOHIDEventSystemClientRef;
extern IOHIDEventSystemClientRef IOHIDEventSystemClientCreate(CFAllocatorRef allocator);
extern void IOHIDEventSystemClientDispatchEvent(IOHIDEventSystemClientRef client, IOHIDEventRef event);
extern IOHIDEventRef IOHIDEventCreateDigitizerEvent(CFAllocatorRef, uint64_t time, uint32_t transducerType, uint32_t index, uint32_t identity,
                                                    uint32_t eventMask, uint32_t buttonMask, double x, double y, double z,
                                                    double tipPressure, double barrelPressure, Boolean range, Boolean touch, uint32_t options);
extern IOHIDEventRef IOHIDEventCreateDigitizerFingerEvent(CFAllocatorRef, uint64_t time, uint32_t index, uint32_t identity, uint32_t eventMask,
                                                          double x, double y, double z, double tipPressure, double twist,
                                                          Boolean range, Boolean touch, uint32_t options);
extern IOHIDEventRef IOHIDEventCreateKeyboardEvent(CFAllocatorRef, uint64_t time, uint32_t page, uint32_t usage, Boolean down, uint32_t flags);
extern void IOHIDEventAppendEvent(IOHIDEventRef parent, IOHIDEventRef child, uint32_t options);
extern void IOHIDEventSetIntegerValue(IOHIDEventRef, uint32_t field, CFIndex value);
extern void IOHIDEventSetFloatValue(IOHIDEventRef, uint32_t field, double value);
extern void IOHIDEventSetSenderID(IOHIDEventRef, uint64_t sender);

enum {
    kDigRange = 1 << 0, kDigTouch = 1 << 1, kDigPosition = 1 << 2, kDigIdentity = 1 << 5, kDigAttribute = 1 << 6, kDigCancel = 1 << 7,
};
#define kTransducerHand 3
#define kFieldIsBuiltIn 4                       // IOHIDEventFieldBase(0) + 4
#define kFieldDigitizerMajorRadius (0xB0000 + 20)
#define kFieldDigitizerMinorRadius (0xB0000 + 21)
#define kFieldDigitizerDisplayIntegrated (0xB0000 + 25)

typedef struct __CFUserNotification *CFUserNotificationRef;
extern CFUserNotificationRef CFUserNotificationCreate(CFAllocatorRef, CFTimeInterval timeout, CFOptionFlags flags, SInt32 *error, CFDictionaryRef dict);
extern SInt32 CFUserNotificationReceiveResponse(CFUserNotificationRef, CFTimeInterval timeout, CFOptionFlags *responseFlags);
extern const CFStringRef kCFUserNotificationAlertHeaderKey;
extern const CFStringRef kCFUserNotificationAlertMessageKey;
extern const CFStringRef kCFUserNotificationDefaultButtonTitleKey;
extern const CFStringRef kCFUserNotificationAlternateButtonTitleKey;

// Daemons get a tiny memory limit by default: the screen buffers and the encoder went past it and
// the system killed nanomirrord the moment mirroring started. Lift the limit for this process.
typedef struct { int32_t priority; uint64_t user_data; } NMJetsamPriority;
extern int memorystatus_control(uint32_t command, int32_t pid, uint32_t flags, void *buffer, size_t size);
static void LiftMemoryLimit(void) {
    pid_t me = getpid();
    NMJetsamPriority pr = {19 /* critical */, 0};
    int a = memorystatus_control(2 /* set priority */, me, 0, &pr, sizeof pr);
    int b = memorystatus_control(5 /* high water mark */, me, (uint32_t)-1, NULL, 0);
    int c = memorystatus_control(6 /* task limit, MB */, me, 1024, NULL, 0);
    int d = memorystatus_control(16 /* not managed */, me, 0, NULL, 0);
    fprintf(stderr, "memory limit: %d %d %d %d\n", a, b, c, d);
}

extern int IOPMAssertionCreateWithName(CFStringRef type, uint32_t level, CFStringRef name, uint32_t *assertionID);
extern int IOPMAssertionRelease(uint32_t assertionID);

#pragma mark - Message types

enum {
    // iPhone -> Mac
    kMsgHello = 1, kMsgAuthResult = 2, kMsgVideoConfig = 3, kMsgVideoFrame = 4, kMsgJPEGFrame = 5,
    kMsgScreenshot = 6, kMsgFile = 7, kMsgNote = 8,
    // Mac -> iPhone
    kMsgAuth = 20, kMsgTouch = 21, kMsgKey = 22, kMsgButton = 23, kMsgScreenshotReq = 24, kMsgFileIn = 25,
    kMsgPaste = 26, kMsgQuality = 27, kMsgKeyframeReq = 28, kMsgScreenOff = 29,
};
enum { kBtnHome = 1, kBtnSwitcher = 2, kBtnLock = 3, kBtnVolUp = 4, kBtnVolDown = 5, kBtnSiri = 6, kBtnSpotlight = 7, kBtnWake = 8, kBtnRespring = 9 };

#define kPort 7389
#define kPairedPath @"/var/mobile/Library/Preferences/com.nano.nanomirror.paired.plist"
#define kInboxDir @"/var/mobile/Documents/NanoMirror"
#define kToMacDir @"/var/mobile/Documents/NanoMirror/To Mac"

static void Log(NSString *fmt, ...) {
    va_list ap; va_start(ap, fmt);
    NSString *s = [[NSString alloc] initWithFormat:fmt arguments:ap];
    va_end(ap);
    fprintf(stderr, "[%s] %s\n", [[NSDate date].description UTF8String], s.UTF8String);
    fflush(stderr);
}

static NSString *Prefix(void) {
    const char *p = getenv("NANOMIRROR_PREFIX");
    return p ? @(p) : @"";
}

#pragma mark - Device info

static NSString *Gestalt(NSString *key) {
    static CFTypeRef (*MG)(CFStringRef) = NULL;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        void *h = dlopen("/usr/lib/libMobileGestalt.dylib", RTLD_NOW);
        if (h) MG = (CFTypeRef (*)(CFStringRef))dlsym(h, "MGCopyAnswer");
    });
    if (!MG) return nil;
    CFTypeRef v = MG((__bridge CFStringRef)key);
    if (!v) return nil;
    id o = CFBridgingRelease(v);
    return [o isKindOfClass:[NSString class]] ? o : [o description];
}

static NSString *DeviceName(void) { return Gestalt(@"UserAssignedDeviceName") ?: @"iPhone"; }

// Worked out once at launch (asking UIScreen later, from another thread, could stall the daemon)
static CGSize gScreenPixels;
static CGSize ScreenPixels(void) {
    if (gScreenPixels.width > 0) return gScreenPixels;
    CGSize s = CGSizeMake([Gestalt(@"main-screen-width") doubleValue], [Gestalt(@"main-screen-height") doubleValue]);
    if (s.width < 100 || s.height < 100) {
        if ([NSThread isMainThread]) { @try { s = [UIScreen mainScreen].nativeBounds.size; } @catch (__unused id e) {} }
    }
    if (s.width < 100 || s.height < 100) s = CGSizeMake(1284, 2778);
    if (s.width > s.height) s = CGSizeMake(s.height, s.width);
    gScreenPixels = s;
    return s;
}

#pragma mark - Touch and keys

static dispatch_queue_t gHIDQueue;
static IOHIDEventSystemClientRef gHID;

static void HIDSend(IOHIDEventRef e) {
    if (!e) return;
    if (!gHID) gHID = IOHIDEventSystemClientCreate(kCFAllocatorDefault);
    IOHIDEventSetSenderID(e, 0x8000000817319371ULL);
    IOHIDEventSystemClientDispatchEvent(gHID, e);
    CFRelease(e);
}

typedef struct { uint8_t ident; float x, y; } MirrorTouch;
static BOOL gTouchDown[8];

// phase: 0 began, 1 moved, 2 ended, 3 cancelled
static void SendTouches(int phase, MirrorTouch *t, int n) {
    uint64_t now = mach_absolute_time();
    BOOL touching = (phase == 0 || phase == 1);
    uint32_t handMask = (phase == 1) ? (kDigPosition | kDigAttribute) : (kDigTouch | kDigIdentity);
    if (phase == 3) handMask |= kDigCancel;
    IOHIDEventRef hand = IOHIDEventCreateDigitizerEvent(kCFAllocatorDefault, now, kTransducerHand, 0, 0, handMask, 0,
                                                        0, 0, 0, 0, 0, touching, touching, 0);
    IOHIDEventSetIntegerValue(hand, kFieldIsBuiltIn, 1);
    IOHIDEventSetIntegerValue(hand, kFieldDigitizerDisplayIntegrated, 1);
    for (int i = 0; i < n; i++) {
        uint8_t idx = t[i].ident % 8;
        uint32_t m = kDigPosition;
        if (phase == 0 || phase == 2 || phase == 3) m |= (kDigTouch | kDigRange);
        if (phase == 3) m |= kDigCancel;
        double x = MIN(1.0, MAX(0.0, t[i].x)), y = MIN(1.0, MAX(0.0, t[i].y));
        IOHIDEventRef f = IOHIDEventCreateDigitizerFingerEvent(kCFAllocatorDefault, now, idx + 1, idx + 2, m,
                                                               x, y, 0, touching ? 0.5 : 0, 0, touching, touching, 0);
        IOHIDEventSetFloatValue(f, kFieldDigitizerMajorRadius, 5);
        IOHIDEventSetFloatValue(f, kFieldDigitizerMinorRadius, 5);
        IOHIDEventAppendEvent(hand, f, 0);
        CFRelease(f);
        gTouchDown[idx] = touching;
    }
    HIDSend(hand);
}

static void SendKey(uint32_t page, uint32_t usage, BOOL down) {
    HIDSend(IOHIDEventCreateKeyboardEvent(kCFAllocatorDefault, mach_absolute_time(), page, usage, down, 0));
}

static void TapKey(uint32_t page, uint32_t usage, double hold) {
    dispatch_async(gHIDQueue, ^{ SendKey(page, usage, YES); });
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(hold * NSEC_PER_SEC)), gHIDQueue, ^{ SendKey(page, usage, NO); });
}

static void RunCommand(NSArray<NSString *> *args, void (^done)(int status, NSString *output));

// iPhone screen off while mirroring (like Apple's iPhone Mirroring): the backlight goes dark,
// but the screen keeps drawing, so the Mac still sees and controls everything.
static BOOL gScreenOffPref = YES;
static BOOL gBacklightOff;
static CFAbsoluteTime gLastDirtyChange;
static void SetBacklight(float factor) {
    static void (*fn)(float, int, float, int) = NULL;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        void *h = dlopen("/System/Library/PrivateFrameworks/BackBoardServices.framework/BackBoardServices", RTLD_NOW);
        if (h) fn = (void (*)(float, int, float, int))dlsym(h, "BKSHIDServicesSetBacklightFactorWithFadeDuration");
    });
    // (the signature differs between iOS versions: these arguments fit all of them, with no fade)
    if (fn) fn(factor, 0, 0, 0);
    gBacklightOff = factor < 0.5;
}
static void KeepBacklightOff(void) {
    for (double t = 0.05; t < 1.3; t += 0.25)
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(t * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ if (gBacklightOff) SetBacklight(0); });
}

static void PressButton(int which) {
    switch (which) {
        case kBtnHome:      TapKey(0x0C, 0x40, 0.05); break;
        case kBtnSwitcher:  TapKey(0x0C, 0x40, 0.04);
                            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.14 * NSEC_PER_SEC)), gHIDQueue, ^{ SendKey(0x0C, 0x40, YES); });
                            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.18 * NSEC_PER_SEC)), gHIDQueue, ^{ SendKey(0x0C, 0x40, NO); });
                            break;
        case kBtnLock:      TapKey(0x0C, 0x30, 0.05); break;
        case kBtnVolUp:     TapKey(0x0C, 0xE9, 0.05); break;
        case kBtnVolDown:   TapKey(0x0C, 0xEA, 0.05); break;
        case kBtnSiri:      TapKey(0x0C, 0x40, 1.2); break;
        case kBtnSpotlight: dispatch_async(gHIDQueue, ^{ SendKey(0x07, 0xE3, YES); SendKey(0x07, 0x2C, YES); SendKey(0x07, 0x2C, NO); SendKey(0x07, 0xE3, NO); }); break;
        case kBtnWake:      TapKey(0x07, 0xE1, 0.03); KeepBacklightOff(); break;   // a Shift press wakes the screen without unlocking anything
        case kBtnRespring: {
            NSString *sb = [Prefix() stringByAppendingString:@"/usr/bin/sbreload"];
            if ([[NSFileManager defaultManager] isExecutableFileAtPath:sb]) RunCommand(@[sb], nil);
            else RunCommand(@[[Prefix() stringByAppendingString:@"/usr/bin/killall"], @"-9", @"SpringBoard"], nil);
            break;
        }
    }
}

#pragma mark - Commands

static void RunCommand(NSArray<NSString *> *args, void (^done)(int status, NSString *output)) {
    dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{
        int fds[2]; pipe(fds);
        posix_spawn_file_actions_t fa; posix_spawn_file_actions_init(&fa);
        posix_spawn_file_actions_adddup2(&fa, fds[1], 1);
        posix_spawn_file_actions_adddup2(&fa, fds[1], 2);
        posix_spawn_file_actions_addclose(&fa, fds[0]);
        char **argv = calloc(args.count + 1, sizeof(char *));
        for (NSUInteger i = 0; i < args.count; i++) argv[i] = strdup(args[i].UTF8String);
        NSString *path = [NSString stringWithFormat:@"%@/usr/bin:%@/bin:%@/usr/sbin:%@/sbin:/usr/bin:/bin:/usr/sbin:/sbin", Prefix(), Prefix(), Prefix(), Prefix()];
        setenv("PATH", path.UTF8String, 1);
        pid_t pid = 0;
        int rc = posix_spawn(&pid, argv[0], &fa, NULL, argv, environ);
        close(fds[1]);
        NSMutableData *out = [NSMutableData data];
        char buf[4096]; ssize_t r;
        while ((r = read(fds[0], buf, sizeof buf)) > 0) [out appendBytes:buf length:r];
        close(fds[0]);
        int status = -1;
        if (rc == 0) waitpid(pid, &status, 0);
        posix_spawn_file_actions_destroy(&fa);
        for (NSUInteger i = 0; i < args.count; i++) free(argv[i]);
        free(argv);
        NSString *text = [[NSString alloc] initWithData:out encoding:NSUTF8StringEncoding] ?: @"";
        if (rc != 0) text = [NSString stringWithFormat:@"Couldn't run %@ (%d)", args.firstObject, rc];
        if (done) done(rc == 0 && WIFEXITED(status) ? WEXITSTATUS(status) : -1, text);
    });
}

#pragma mark - Connection

@interface NMClient : NSObject
@property (nonatomic) int fd;
@property (nonatomic) BOOL authed;
@property (nonatomic, copy) NSData *nonce;
@property (nonatomic, copy) NSString *macName;
@end
@implementation NMClient @end

static NMClient *gClient;
static dispatch_queue_t gSendQueue, gNetQueue, gCaptureQueue;
static dispatch_source_t gReadSource;
static volatile int64_t gPendingBytes;
static uint32_t gAssertion;

static BOOL WriteAll(int fd, const uint8_t *p, size_t n) {
    while (n > 0) {
        ssize_t w = send(fd, p, n, 0);
        if (w < 0) { if (errno == EINTR) continue; return NO; }
        p += w; n -= (size_t)w;
    }
    return YES;
}

static void SendMessage(uint8_t type, NSData *payload) {
    NMClient *c = gClient;
    if (!c) return;
    uint32_t len = htonl((uint32_t)payload.length + 1);
    NSMutableData *m = [NSMutableData dataWithCapacity:payload.length + 5];
    [m appendBytes:&len length:4]; [m appendBytes:&type length:1];
    if (payload) [m appendData:payload];
    __atomic_fetch_add(&gPendingBytes, (int64_t)m.length, __ATOMIC_RELAXED);
    dispatch_async(gSendQueue, ^{
        if (gClient == c) WriteAll(c.fd, m.bytes, m.length);
        __atomic_fetch_sub(&gPendingBytes, (int64_t)m.length, __ATOMIC_RELAXED);
    });
}

static void SendJSON(uint8_t type, NSDictionary *d) {
    SendMessage(type, [NSJSONSerialization dataWithJSONObject:d options:0 error:nil]);
}

static void SendNote(NSString *kind, BOOL ok, NSString *text) {
    SendJSON(kMsgNote, @{@"kind": kind, @"ok": @(ok), @"text": text ?: @""});
}

#pragma mark - Pairing

static NSMutableDictionary *PairedMacs(void) {
    NSDictionary *d = [NSDictionary dictionaryWithContentsOfFile:kPairedPath];
    return d ? [d mutableCopy] : [NSMutableDictionary dictionary];
}

static NSString *Hex(NSData *d) {
    NSMutableString *s = [NSMutableString stringWithCapacity:d.length * 2];
    const uint8_t *b = d.bytes;
    for (NSUInteger i = 0; i < d.length; i++) [s appendFormat:@"%02x", b[i]];
    return s;
}

static NSData *RandomBytes(size_t n) {
    NSMutableData *d = [NSMutableData dataWithLength:n];
    if (SecRandomCopyBytes(kSecRandomDefault, n, d.mutableBytes) != 0) arc4random_buf(d.mutableBytes, n);
    return d;
}

static NSString *HMACHex(NSString *keyHex, NSData *msg) {
    NSData *key = [keyHex dataUsingEncoding:NSUTF8StringEncoding];
    uint8_t out[CC_SHA256_DIGEST_LENGTH];
    CCHmac(kCCHmacAlgSHA256, key.bytes, key.length, msg.bytes, msg.length, out);
    return Hex([NSData dataWithBytes:out length:sizeof out]);
}

static BOOL AskToAllow(NSString *macName) {
    NSDictionary *d = @{
        (__bridge NSString *)kCFUserNotificationAlertHeaderKey: @"Allow Mirroring?",
        (__bridge NSString *)kCFUserNotificationAlertMessageKey: [NSString stringWithFormat:@"“%@” wants to see and control this iPhone with NanoMirror.", macName],
        (__bridge NSString *)kCFUserNotificationDefaultButtonTitleKey: @"Allow",
        (__bridge NSString *)kCFUserNotificationAlternateButtonTitleKey: @"Don't Allow",
        @"SBUserNotificationDismissOnLock": @NO,
        @"SBUserNotificationDontDismissOnUnlock": @YES,
        @"DismissOnLock": @NO,
    };
    SInt32 err = 0;
    CFUserNotificationRef n = CFUserNotificationCreate(kCFAllocatorDefault, 90, 0, &err, (__bridge CFDictionaryRef)d);
    if (!n) { Log(@"Couldn't show the pairing alert (%d)", (int)err); return NO; }
    CFOptionFlags resp = 3;
    CFUserNotificationReceiveResponse(n, 90, &resp);
    CFRelease(n);
    return (resp & 3) == 0;   // default button
}

#pragma mark - Screen capture and encoding

static int gFPS = 30;
static int gBitrateKbps = 9000;
static BOOL gUseJPEG;
static BOOL gForceKey = YES;
static BOOL gStreaming;
static dispatch_source_t gFrameTimer;
static VTCompressionSessionRef gEncoder;
static IOSurfaceRef gSurfaces[3];
static int gSurfaceIndex;
static size_t gW, gH;
static CFIndex gLastDirty = -1;
static CFAbsoluteTime gLastSent;
static int gEncodeErrors;

static IOSurfaceRef MakeSurface(size_t w, size_t h) {
    size_t bpr = IOSurfaceAlignProperty(kIOSurfaceBytesPerRow, w * 4);
    NSDictionary *p = @{
        (__bridge NSString *)kIOSurfaceWidth: @(w),
        (__bridge NSString *)kIOSurfaceHeight: @(h),
        (__bridge NSString *)kIOSurfaceBytesPerElement: @4,
        (__bridge NSString *)kIOSurfaceBytesPerRow: @(bpr),
        (__bridge NSString *)kIOSurfaceAllocSize: @(bpr * h),
        (__bridge NSString *)kIOSurfacePixelFormat: @((uint32_t)'BGRA'),
    };
    return IOSurfaceCreate((__bridge CFDictionaryRef)p);
}

static CGImageRef ImageFromSurface(IOSurfaceRef s) {
    IOSurfaceLock(s, kIOSurfaceLockReadOnly, NULL);
    size_t w = IOSurfaceGetWidth(s), h = IOSurfaceGetHeight(s), bpr = IOSurfaceGetBytesPerRow(s);
    CGColorSpaceRef cs = CGColorSpaceCreateWithName(kCGColorSpaceSRGB);
    CGContextRef ctx = CGBitmapContextCreate(IOSurfaceGetBaseAddress(s), w, h, 8, bpr, cs,
                                             kCGImageAlphaNoneSkipFirst | kCGBitmapByteOrder32Little);
    CGImageRef img = ctx ? CGBitmapContextCreateImage(ctx) : NULL;
    if (ctx) CGContextRelease(ctx);
    CGColorSpaceRelease(cs);
    IOSurfaceUnlock(s, kIOSurfaceLockReadOnly, NULL);
    return img;
}

static NSData *EncodeImage(CGImageRef img, CFStringRef type, double quality, double scale) {
    if (!img) return nil;
    CGImageRef use = img;
    CGImageRef scaled = NULL;
    if (scale < 0.999) {
        size_t w = (size_t)(CGImageGetWidth(img) * scale), h = (size_t)(CGImageGetHeight(img) * scale);
        CGColorSpaceRef cs = CGColorSpaceCreateWithName(kCGColorSpaceSRGB);
        CGContextRef ctx = CGBitmapContextCreate(NULL, w, h, 8, 0, cs, kCGImageAlphaNoneSkipFirst | kCGBitmapByteOrder32Little);
        CGColorSpaceRelease(cs);
        if (ctx) {
            CGContextSetInterpolationQuality(ctx, kCGInterpolationMedium);
            CGContextDrawImage(ctx, CGRectMake(0, 0, w, h), img);
            scaled = CGBitmapContextCreateImage(ctx);
            CGContextRelease(ctx);
            if (scaled) use = scaled;
        }
    }
    NSMutableData *d = [NSMutableData data];
    CGImageDestinationRef dst = CGImageDestinationCreateWithData((__bridge CFMutableDataRef)d, type, 1, NULL);
    if (!dst) { if (scaled) CGImageRelease(scaled); return nil; }
    NSDictionary *opts = @{(__bridge NSString *)kCGImageDestinationLossyCompressionQuality: @(quality)};
    CGImageDestinationAddImage(dst, use, (__bridge CFDictionaryRef)opts);
    BOOL ok = CGImageDestinationFinalize(dst);
    CFRelease(dst);
    if (scaled) CGImageRelease(scaled);
    return ok ? d : nil;
}

static void EncoderOutput(void *refcon, void *frameRef, OSStatus status, VTEncodeInfoFlags flags, CMSampleBufferRef sb) {
    if (status != noErr || !sb) { if (status != noErr) { gEncodeErrors++; Log(@"Encode error %d", (int)status); } return; }
    gEncodeErrors = 0;
    BOOL key = YES;
    CFArrayRef atts = CMSampleBufferGetSampleAttachmentsArray(sb, false);
    if (atts && CFArrayGetCount(atts) > 0) {
        CFDictionaryRef a = CFArrayGetValueAtIndex(atts, 0);
        if (CFDictionaryContainsKey(a, kCMSampleAttachmentKey_NotSync)) key = NO;
    }
    if (key) {
        CMFormatDescriptionRef fd = CMSampleBufferGetFormatDescription(sb);
        const uint8_t *sps = NULL, *pps = NULL; size_t spsLen = 0, ppsLen = 0;
        if (CMVideoFormatDescriptionGetH264ParameterSetAtIndex(fd, 0, &sps, &spsLen, NULL, NULL) == noErr &&
            CMVideoFormatDescriptionGetH264ParameterSetAtIndex(fd, 1, &pps, &ppsLen, NULL, NULL) == noErr) {
            NSMutableData *cfg = [NSMutableData data];
            uint32_t w = htonl((uint32_t)gW), h = htonl((uint32_t)gH);
            uint16_t sl = htons((uint16_t)spsLen), pl = htons((uint16_t)ppsLen);
            [cfg appendBytes:&w length:4]; [cfg appendBytes:&h length:4];
            [cfg appendBytes:&sl length:2]; [cfg appendBytes:sps length:spsLen];
            [cfg appendBytes:&pl length:2]; [cfg appendBytes:pps length:ppsLen];
            SendMessage(kMsgVideoConfig, cfg);
        }
    }
    CMBlockBufferRef bb = CMSampleBufferGetDataBuffer(sb);
    size_t total = CMBlockBufferGetDataLength(bb);
    NSMutableData *m = [NSMutableData dataWithLength:total + 1];
    ((uint8_t *)m.mutableBytes)[0] = key ? 1 : 0;
    CMBlockBufferCopyDataBytes(bb, 0, total, (uint8_t *)m.mutableBytes + 1);
    SendMessage(kMsgVideoFrame, m);
}

static void StopEncoder(void) {
    if (gEncoder) { VTCompressionSessionCompleteFrames(gEncoder, kCMTimeInvalid); VTCompressionSessionInvalidate(gEncoder); CFRelease(gEncoder); gEncoder = NULL; }
}

static BOOL StartEncoder(void) {
    StopEncoder();
    OSStatus st = VTCompressionSessionCreate(kCFAllocatorDefault, (int32_t)gW, (int32_t)gH, kCMVideoCodecType_H264, NULL, NULL, NULL,
                                             EncoderOutput, NULL, &gEncoder);
    if (st != noErr || !gEncoder) { Log(@"H.264 encoder unavailable (%d), using JPEG", (int)st); gEncoder = NULL; return NO; }
    VTSessionSetProperty(gEncoder, kVTCompressionPropertyKey_RealTime, kCFBooleanTrue);
    VTSessionSetProperty(gEncoder, kVTCompressionPropertyKey_ProfileLevel, kVTProfileLevel_H264_High_AutoLevel);
    VTSessionSetProperty(gEncoder, kVTCompressionPropertyKey_AllowFrameReordering, kCFBooleanFalse);
    VTSessionSetProperty(gEncoder, kVTCompressionPropertyKey_MaxKeyFrameInterval, (__bridge CFTypeRef)@(gFPS * 4));
    VTSessionSetProperty(gEncoder, kVTCompressionPropertyKey_MaxKeyFrameIntervalDuration, (__bridge CFTypeRef)@4);
    VTSessionSetProperty(gEncoder, kVTCompressionPropertyKey_ExpectedFrameRate, (__bridge CFTypeRef)@(gFPS));
    VTSessionSetProperty(gEncoder, kVTCompressionPropertyKey_AverageBitRate, (__bridge CFTypeRef)@(gBitrateKbps * 1000));
    NSArray *limits = @[@(gBitrateKbps * 1000 / 8 * 2), @1];
    VTSessionSetProperty(gEncoder, kVTCompressionPropertyKey_DataRateLimits, (__bridge CFArrayRef)limits);
    VTCompressionSessionPrepareToEncodeFrames(gEncoder);
    gForceKey = YES;
    return YES;
}

static void CaptureFrame(void) {
    if (!gStreaming || !gClient.authed) return;
    static int tick;
    if (gScreenOffPref && ++tick % (gFPS * 2) == 0) dispatch_async(dispatch_get_main_queue(), ^{ SetBacklight(0); });   // iOS turns it back up after a wake
    if (gPendingBytes > 3 * 1024 * 1024) { gForceKey = YES; return; }   // Wi-Fi is behind: skip, then start clean
    CFIndex dirty = CARenderServerGetDirtyFrameCount(NULL);
    CFAbsoluteTime now = CFAbsoluteTimeGetCurrent();
    if (dirty == gLastDirty && !gForceKey && now - gLastSent < 1.0) return;   // nothing changed on screen
    if (dirty != gLastDirty) gLastDirtyChange = now;
    gLastDirty = dirty; gLastSent = now;

    IOSurfaceRef s = gSurfaces[gSurfaceIndex];
    gSurfaceIndex = (gSurfaceIndex + 1) % 2;
    CARenderServerRenderDisplay(0, CFSTR("LCD"), s, 0, 0);

    if (!gUseJPEG && gEncoder) {
        CVPixelBufferRef pb = NULL;
        NSDictionary *attrs = @{(NSString *)kCVPixelBufferIOSurfacePropertiesKey: @{}};
        if (CVPixelBufferCreateWithIOSurface(kCFAllocatorDefault, s, (__bridge CFDictionaryRef)attrs, &pb) != kCVReturnSuccess || !pb) return;
        CMTime pts = CMTimeMakeWithSeconds(CACurrentMediaTime(), 1000000);
        NSDictionary *opts = gForceKey ? @{(NSString *)kVTEncodeFrameOptionKey_ForceKeyFrame: @YES} : nil;
        gForceKey = NO;
        OSStatus st = VTCompressionSessionEncodeFrame(gEncoder, pb, pts, kCMTimeInvalid, (__bridge CFDictionaryRef)opts, NULL, NULL);
        CVPixelBufferRelease(pb);
        if (st != noErr || gEncodeErrors > 10) {
            Log(@"Encoder failing (%d): switching to JPEG", (int)st);
            gUseJPEG = YES; StopEncoder();
            SendNote(@"info", YES, @"Using JPEG video (the H.264 encoder isn't available)");
        }
        return;
    }
    gForceKey = NO;
    CGImageRef img = ImageFromSurface(s);
    NSData *jpg = EncodeImage(img, CFSTR("public.jpeg"), 0.55, 0.5);
    if (img) CGImageRelease(img);
    if (jpg) SendMessage(kMsgJPEGFrame, jpg);
}

static void StartStreaming(void) {
    dispatch_async(gCaptureQueue, ^{
        if (gStreaming) return;
        CGSize px = ScreenPixels();
        gW = (size_t)px.width; gH = (size_t)px.height;
        for (int i = 0; i < 2; i++) { if (gSurfaces[i]) CFRelease(gSurfaces[i]); gSurfaces[i] = MakeSurface(gW, gH); }
        Log(@"Screen buffers ready");
        if (!gUseJPEG && !StartEncoder()) gUseJPEG = YES;
        Log(@"Encoder: %@", gUseJPEG ? @"JPEG" : @"H.264");
        gStreaming = YES; gLastDirty = -1; gForceKey = YES;
        gFrameTimer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, gCaptureQueue);
        int fps = gUseJPEG ? MIN(gFPS, 20) : gFPS;
        dispatch_source_set_timer(gFrameTimer, DISPATCH_TIME_NOW, NSEC_PER_SEC / fps, NSEC_PER_MSEC);
        dispatch_source_set_event_handler(gFrameTimer, ^{ @autoreleasepool { CaptureFrame(); } });
        dispatch_resume(gFrameTimer);
        if (!gAssertion) IOPMAssertionCreateWithName(CFSTR("PreventUserIdleDisplaySleep"), 255, CFSTR("NanoMirror is mirroring"), &gAssertion);
        gLastDirtyChange = CFAbsoluteTimeGetCurrent();
        dispatch_async(dispatch_get_main_queue(), ^{ if (gScreenOffPref) { SetBacklight(0); KeepBacklightOff(); } });
        TapKey(0x07, 0xE1, 0.03);   // wake the screen if it was off, so there's a picture
        Log(@"Streaming %zux%zu at %d fps (%@)", gW, gH, fps, gUseJPEG ? @"JPEG" : @"H.264");
    });
}

static void StopStreaming(void) {
    dispatch_async(gCaptureQueue, ^{
        if (!gStreaming) return;
        gStreaming = NO;
        if (gFrameTimer) { dispatch_source_cancel(gFrameTimer); gFrameTimer = nil; }
        StopEncoder();
        if (gAssertion) { IOPMAssertionRelease(gAssertion); gAssertion = 0; }
        dispatch_async(dispatch_get_main_queue(), ^{ SetBacklight(1); });
        Log(@"Streaming stopped");
    });
}

static void RestartStreaming(void) {
    StopStreaming();
    dispatch_async(gCaptureQueue, ^{ StartStreaming(); });
}

static void SendScreenshot(void) {
    dispatch_async(gCaptureQueue, ^{
        CGSize px = ScreenPixels();
        IOSurfaceRef s = MakeSurface((size_t)px.width, (size_t)px.height);
        if (!s) return;
        CARenderServerRenderDisplay(0, CFSTR("LCD"), s, 0, 0);
        CGImageRef img = ImageFromSurface(s);
        CFRelease(s);
        NSData *png = EncodeImage(img, CFSTR("public.png"), 1.0, 1.0);
        if (img) CGImageRelease(img);
        if (png) SendMessage(kMsgScreenshot, png);
        else SendNote(@"screenshot", NO, @"Couldn't take the screenshot");
    });
}

#pragma mark - Files

static NSString *SafeName(NSString *name) {
    NSString *n = [[name lastPathComponent] stringByReplacingOccurrencesOfString:@"/" withString:@"-"];
    if (!n.length || [n hasPrefix:@"."]) n = [@"file" stringByAppendingString:n ?: @""];
    return n;
}

static void ChownMobile(NSString *path) { chown(path.fileSystemRepresentation, 501, 501); }

static void ReceiveFile(uint8_t flags, NSString *name, NSData *data) {
    NSFileManager *fm = [NSFileManager defaultManager];
    [fm createDirectoryAtPath:kInboxDir withIntermediateDirectories:YES attributes:nil error:nil];
    ChownMobile(kInboxDir);
    NSString *path = [kInboxDir stringByAppendingPathComponent:SafeName(name)];
    if (![data writeToFile:path atomically:YES]) { SendNote(@"file", NO, [NSString stringWithFormat:@"Couldn't save %@", name]); return; }
    ChownMobile(path);
    BOOL install = (flags & 1) && [[path.pathExtension lowercaseString] isEqualToString:@"deb"];
    if (!install) { SendNote(@"file", YES, [NSString stringWithFormat:@"Saved to %@ (open it in Filza)", path]); return; }
    SendNote(@"install", YES, [NSString stringWithFormat:@"Installing %@…", name]);
    NSString *dpkg = [Prefix() stringByAppendingString:@"/usr/bin/dpkg"];
    RunCommand(@[dpkg, @"-i", path], ^(int status, NSString *output) {
        NSString *tail = output.length > 1500 ? [output substringFromIndex:output.length - 1500] : output;
        SendNote(@"install", status == 0, status == 0 ? [NSString stringWithFormat:@"Installed %@. Respring to load it.", name] : tail);
    });
}

// Files you put in Documents/NanoMirror/To Mac (with Filza) go to the Mac's Downloads.
static void CheckOutbox(void) {
    if (!gClient.authed) return;
    NSFileManager *fm = [NSFileManager defaultManager];
    [fm createDirectoryAtPath:kToMacDir withIntermediateDirectories:YES attributes:nil error:nil];
    ChownMobile(kInboxDir); ChownMobile(kToMacDir);
    for (NSString *n in [fm contentsOfDirectoryAtPath:kToMacDir error:nil]) {
        if ([n hasPrefix:@"."]) continue;
        NSString *p = [kToMacDir stringByAppendingPathComponent:n];
        BOOL dir = NO;
        if (![fm fileExistsAtPath:p isDirectory:&dir] || dir) continue;
        NSDictionary *a = [fm attributesOfItemAtPath:p error:nil];
        if ([a.fileModificationDate timeIntervalSinceNow] > -2) continue;   // still being copied
        if ([a fileSize] > 500ull * 1024 * 1024) continue;
        NSData *d = [NSData dataWithContentsOfFile:p options:NSDataReadingMappedIfSafe error:nil];
        if (!d) continue;
        NSData *nm = [n dataUsingEncoding:NSUTF8StringEncoding];
        uint16_t nl = htons((uint16_t)nm.length);
        NSMutableData *m = [NSMutableData dataWithBytes:&nl length:2];
        [m appendData:nm]; [m appendData:d];
        SendMessage(kMsgFile, m);
        [fm removeItemAtPath:p error:nil];
    }
}

static void SetPasteboard(NSString *text, BOOL paste) {
    dispatch_async(dispatch_get_main_queue(), ^{
        @try { [UIPasteboard generalPasteboard].string = text; } @catch (__unused id e) {}
        if (paste) dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.15 * NSEC_PER_SEC)), gHIDQueue, ^{
            SendKey(0x07, 0xE3, YES); SendKey(0x07, 0x19, YES); SendKey(0x07, 0x19, NO); SendKey(0x07, 0xE3, NO);
        });
    });
}

#pragma mark - Incoming messages

static void EndClient(NMClient *c, NSString *why) {
    if (gClient != c) return;
    Log(@"Mac disconnected: %@", why);
    gClient = nil;
    if (gReadSource) { dispatch_source_cancel(gReadSource); gReadSource = nil; }
    // Lift any finger still down, so the phone isn't left with a stuck touch
    dispatch_async(gHIDQueue, ^{
        MirrorTouch t[8]; int n = 0;
        for (int i = 0; i < 8; i++) if (gTouchDown[i]) t[n++] = (MirrorTouch){(uint8_t)i, 0.5f, 0.5f};
        if (n) SendTouches(3, t, n);
    });
    StopStreaming();
    dispatch_async(gSendQueue, ^{ close(c.fd); });
}

static float ReadFloat(const uint8_t *p) { uint32_t v; memcpy(&v, p, 4); v = ntohl(v); float f; memcpy(&f, &v, 4); return f; }

static void HandleMessage(NMClient *c, uint8_t type, NSData *payload) {
    const uint8_t *p = payload.bytes; NSUInteger n = payload.length;
    if (!c.authed && type != kMsgAuth) return;
    switch (type) {
        case kMsgAuth: {
            NSDictionary *d = [NSJSONSerialization JSONObjectWithData:payload options:0 error:nil];
            if (![d isKindOfClass:[NSDictionary class]]) { EndClient(c, @"bad hello"); return; }
            NSString *macId = [d[@"id"] description] ?: @"", *macName = [d[@"name"] description] ?: @"Mac", *mac = [d[@"mac"] description] ?: @"";
            c.macName = macName;
            NSMutableDictionary *paired = PairedMacs();
            NSString *token = paired[macId][@"token"];
            if (token.length && [HMACHex(token, c.nonce) isEqualToString:mac]) {
                c.authed = YES;
                SendJSON(kMsgAuthResult, @{@"ok": @YES});
                Log(@"%@ connected", macName);
                StartStreaming();
                return;
            }
            // New Mac (or its key was forgotten): ask on the iPhone
            dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{
                BOOL ok = AskToAllow(macName);
                dispatch_async(gNetQueue, ^{
                    if (gClient != c) return;
                    if (!ok) { SendJSON(kMsgAuthResult, @{@"ok": @NO, @"reason": @"Not allowed on the iPhone"}); return; }
                    NSString *tok = Hex(RandomBytes(32));
                    NSMutableDictionary *pd = PairedMacs();
                    pd[macId] = @{@"token": tok, @"name": macName, @"since": [NSDate date]};
                    [pd writeToFile:kPairedPath atomically:YES];
                    c.authed = YES;
                    SendJSON(kMsgAuthResult, @{@"ok": @YES, @"token": tok});
                    Log(@"Paired with %@", macName);
                    StartStreaming();
                });
            });
            break;
        }
        case kMsgTouch: {
            if (n < 2) return;
            int phase = p[0], count = MIN(p[1], 5);
            if (n < 2 + (NSUInteger)count * 9) return;
            struct { MirrorTouch t[5]; } box;
            for (int i = 0; i < count; i++) {
                const uint8_t *q = p + 2 + i * 9;
                box.t[i] = (MirrorTouch){q[0], ReadFloat(q + 1), ReadFloat(q + 5)};
            }
            // The iPhone's screen went to sleep (power button, or it was off): wake it first, quietly
            if (phase == 0 && CFAbsoluteTimeGetCurrent() - gLastDirtyChange > 2.5) {
                dispatch_async(gHIDQueue, ^{ SendKey(0x07, 0xE1, YES); SendKey(0x07, 0xE1, NO); });
                if (gScreenOffPref) KeepBacklightOff();
                gLastDirtyChange = CFAbsoluteTimeGetCurrent();
                gForceKey = YES;
            }
            dispatch_async(gHIDQueue, ^{ __typeof__(box) b = box; SendTouches(phase, b.t, count); });
            break;
        }
        case kMsgKey: {
            if (n < 5) return;
            uint16_t page, usage; memcpy(&page, p, 2); memcpy(&usage, p + 2, 2);
            BOOL down = p[4] != 0;
            uint32_t pg = ntohs(page), us = ntohs(usage);
            dispatch_async(gHIDQueue, ^{ SendKey(pg, us, down); });
            break;
        }
        case kMsgButton: if (n >= 1) PressButton(p[0]); break;
        case kMsgScreenshotReq: SendScreenshot(); break;
        case kMsgFileIn: {
            if (n < 3) return;
            uint8_t flags = p[0]; uint16_t nl; memcpy(&nl, p + 1, 2); nl = ntohs(nl);
            if (n < 3u + nl) return;
            NSString *name = [[NSString alloc] initWithBytes:p + 3 length:nl encoding:NSUTF8StringEncoding] ?: @"file";
            NSData *data = [payload subdataWithRange:NSMakeRange(3 + nl, n - 3 - nl)];
            dispatch_async(dispatch_get_global_queue(QOS_CLASS_UTILITY, 0), ^{ ReceiveFile(flags, name, data); });
            break;
        }
        case kMsgPaste: {
            if (n < 1) return;
            NSString *text = [[NSString alloc] initWithBytes:p + 1 length:n - 1 encoding:NSUTF8StringEncoding] ?: @"";
            SetPasteboard(text, p[0] != 0);
            break;
        }
        case kMsgQuality: {
            if (n < 6) return;
            uint32_t kbps; memcpy(&kbps, p + 1, 4);
            gFPS = MAX(10, MIN(60, p[0])); gBitrateKbps = MAX(1000, MIN(40000, (int)ntohl(kbps))); gUseJPEG = p[5] != 0;
            RestartStreaming();
            break;
        }
        case kMsgKeyframeReq: gForceKey = YES; break;
        case kMsgScreenOff: {
            if (n < 1) return;
            gScreenOffPref = p[0] != 0;
            dispatch_async(dispatch_get_main_queue(), ^{ SetBacklight(gScreenOffPref && gStreaming ? 0 : 1); if (gScreenOffPref) KeepBacklightOff(); });
            break;
        }
    }
}

static void Accept(int lfd) {
    struct sockaddr_in6 addr; socklen_t al = sizeof addr;
    int fd = accept(lfd, (struct sockaddr *)&addr, &al);
    if (fd < 0) return;
    int one = 1;
    setsockopt(fd, SOL_SOCKET, SO_NOSIGPIPE, &one, sizeof one);
    setsockopt(fd, IPPROTO_TCP, TCP_NODELAY, &one, sizeof one);
    int sndbuf = 4 * 1024 * 1024; setsockopt(fd, SOL_SOCKET, SO_SNDBUF, &sndbuf, sizeof sndbuf);
    if (gClient) EndClient(gClient, @"another Mac connected");   // one Mac at a time
    NMClient *c = [NMClient new];
    c.fd = fd; c.nonce = RandomBytes(16);
    gClient = c;
    Log(@"Mac connecting (fd %d)", fd);

    CGSize px = ScreenPixels();
    SendJSON(kMsgHello, @{@"name": DeviceName(), @"model": Gestalt(@"ProductType") ?: @"iPhone", @"w": @(px.width), @"h": @(px.height),
                          @"nonce": Hex(c.nonce), @"version": @"0.3",
                          @"ios": Gestalt(@"ProductVersion") ?: @""});
    Log(@"Sent hello (%.0fx%.0f)", px.width, px.height);

    __block NSMutableData *buf = [NSMutableData data];
    gReadSource = dispatch_source_create(DISPATCH_SOURCE_TYPE_READ, (uintptr_t)fd, 0, gNetQueue);
    dispatch_source_set_event_handler(gReadSource, ^{
        uint8_t tmp[65536];
        ssize_t r = recv(fd, tmp, sizeof tmp, 0);
        if (r <= 0) { EndClient(c, r == 0 ? @"closed" : @"read error"); return; }
        [buf appendBytes:tmp length:(NSUInteger)r];
        while (buf.length >= 5) {
            uint32_t len; memcpy(&len, buf.bytes, 4); len = ntohl(len);
            if (len < 1 || len > 600u * 1024 * 1024) { EndClient(c, @"bad message"); return; }
            if (buf.length < 4 + len) break;
            uint8_t type = ((const uint8_t *)buf.bytes)[4];
            NSData *payload = [buf subdataWithRange:NSMakeRange(5, len - 1)];
            [buf replaceBytesInRange:NSMakeRange(0, 4 + len) withBytes:NULL length:0];
            @autoreleasepool { HandleMessage(c, type, payload); }
            if (gClient != c) return;
        }
    });
    dispatch_resume(gReadSource);
}

#pragma mark - Main

@interface NMBonjour : NSObject <NSNetServiceDelegate>
@property (nonatomic, strong) NSNetService *service;
@end
@implementation NMBonjour
- (void)netService:(NSNetService *)sender didNotPublish:(NSDictionary *)errorDict { Log(@"Bonjour publish failed: %@", errorDict); }
- (void)netServiceDidPublish:(NSNetService *)sender { Log(@"Visible on the network as “%@”", sender.name); }
@end

int main(int argc, char **argv) {
    @autoreleasepool {
        signal(SIGPIPE, SIG_IGN);
        LiftMemoryLimit();
        SetBacklight(1);   // never leave the screen dark after a restart
        signal(SIGTERM, SIG_IGN);
        dispatch_source_t term = dispatch_source_create(DISPATCH_SOURCE_TYPE_SIGNAL, SIGTERM, 0, dispatch_get_main_queue());
        dispatch_source_set_event_handler(term, ^{ SetBacklight(1); exit(0); });
        dispatch_resume(term);
        objc_setAssociatedObject(NSProcessInfo.processInfo, "term", term, OBJC_ASSOCIATION_RETAIN);
        gHIDQueue = dispatch_queue_create("nanomirror.hid", DISPATCH_QUEUE_SERIAL);
        gSendQueue = dispatch_queue_create("nanomirror.send", DISPATCH_QUEUE_SERIAL);
        gNetQueue = dispatch_queue_create("nanomirror.net", DISPATCH_QUEUE_SERIAL);
        gCaptureQueue = dispatch_queue_create("nanomirror.capture", dispatch_queue_attr_make_with_qos_class(DISPATCH_QUEUE_SERIAL, QOS_CLASS_USER_INTERACTIVE, 0));

        int lfd = socket(AF_INET6, SOCK_STREAM, 0);
        int one = 1, zero = 0;
        setsockopt(lfd, SOL_SOCKET, SO_REUSEADDR, &one, sizeof one);
        setsockopt(lfd, IPPROTO_IPV6, IPV6_V6ONLY, &zero, sizeof zero);   // IPv4 too
        struct sockaddr_in6 a = {0};
        a.sin6_len = sizeof a; a.sin6_family = AF_INET6; a.sin6_port = htons(kPort); a.sin6_addr = in6addr_any;
        if (bind(lfd, (struct sockaddr *)&a, sizeof a) != 0 || listen(lfd, 4) != 0) { Log(@"Couldn't listen on port %d (%s)", kPort, strerror(errno)); return 1; }
        dispatch_source_t acc = dispatch_source_create(DISPATCH_SOURCE_TYPE_READ, (uintptr_t)lfd, 0, gNetQueue);
        dispatch_source_set_event_handler(acc, ^{ Accept(lfd); });
        dispatch_resume(acc);

        NMBonjour *bj = [NMBonjour new];
        bj.service = [[NSNetService alloc] initWithDomain:@"local." type:@"_nanomirror._tcp." name:DeviceName() port:kPort];
        bj.service.delegate = bj;
        [bj.service scheduleInRunLoop:[NSRunLoop mainRunLoop] forMode:NSDefaultRunLoopMode];
        [bj.service publish];

        dispatch_source_t outbox = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, dispatch_get_global_queue(QOS_CLASS_UTILITY, 0));
        dispatch_source_set_timer(outbox, DISPATCH_TIME_NOW, 2 * NSEC_PER_SEC, NSEC_PER_SEC / 2);
        dispatch_source_set_event_handler(outbox, ^{ @autoreleasepool { CheckOutbox(); } });
        dispatch_resume(outbox);

        CGSize px = ScreenPixels();
        Log(@"nanomirrord started (port %d, screen %.0fx%.0f, name %@)", kPort, px.width, px.height, DeviceName());
        CFRunLoopRun();
        (void)acc; (void)outbox; (void)bj;
    }
    return 0;
}
