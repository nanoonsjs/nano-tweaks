// ===================== Messages26: Keep Unsent Messages =====================
// M26Keeper (in imagent) saves a message right before an unsend wipes it. Here "X unsent a message" gets the
// original text under it, and Messages26 settings list them all (photos / videos / files open from there).
// Included from Tweak.x before %ctor.
#import <QuickLook/QuickLook.h>

#define UNSENT_DIR @"/var/mobile/Library/SMS/M26Unsent"
#define UNSENT_LIST UNSENT_DIR @"/unsent.plist"

static NSDictionary *gUnsent; static NSDate *gUnsentAt;
static NSDictionary *UnsentAll(void) {
    NSDate *m = [[NSFileManager defaultManager] attributesOfItemAtPath:UNSENT_LIST error:nil][NSFileModificationDate];
    if (!gUnsent || (m && ![m isEqualToDate:gUnsentAt])) {
        gUnsent = [NSDictionary dictionaryWithContentsOfFile:UNSENT_LIST] ?: @{};
        gUnsentAt = m;
    }
    return gUnsent;
}
static NSArray *UnsentRows(void) {
    NSMutableArray *a = [NSMutableArray array];
    [UnsentAll() enumerateKeysAndObjectsUsingBlock:^(NSString *k, NSDictionary *d, BOOL *stop) {
        if (![d isKindOfClass:[NSDictionary class]]) return;
        NSMutableDictionary *r = [d mutableCopy]; r[@"guid"] = k; [a addObject:r];
    }];
    [a sortUsingComparator:^NSComparisonResult(NSDictionary *x, NSDictionary *y) { return [y[@"unsentAt"] compare:x[@"unsentAt"]]; }];
    return a;
}
static void UnsentRemove(NSString *guid) {
    NSMutableDictionary *all = [UnsentAll() mutableCopy];
    [all removeObjectForKey:guid];
    [all writeToFile:UNSENT_LIST atomically:YES];
    [[NSFileManager defaultManager] removeItemAtPath:[UNSENT_DIR stringByAppendingPathComponent:guid] error:nil];
    gUnsent = nil;
}

#pragma mark - "X unsent a message" shows what it said

static id (*origRetractText)(id, SEL, unsigned long long, id, BOOL, BOOL, id);
static id RetractText(id self, SEL _cmd, unsigned long long cnt, id names, BOOL fromMe, BOOL failed, id sender) {
    id s = origRetractText(self, _cmd, cnt, names, fromMe, failed, sender);
    if (fromMe || failed || !Opt(@"keepunsent") || !ProUnlocked() || ![s isKindOfClass:[NSAttributedString class]]) return s;
    @try {
        id im = [self valueForKey:@"imMessageRetractionChatItem"];
        NSString *guid = [im valueForKey:@"messageGUID"];
        NSDictionary *d = guid ? UnsentAll()[guid] : nil;
        if (!d) return s;
        NSString *text = d[@"text"];
        NSUInteger nf = [d[@"files"] count];
        NSString *extra = text.length ? [NSString stringWithFormat:@"\n“%@”", text] : @"";
        if (nf) extra = [extra stringByAppendingFormat:@"\n%lu attachment%@ kept · Messages26 settings", (unsigned long)nf, nf == 1 ? @"" : @"s"];
        if (!extra.length) return s;
        NSMutableAttributedString *m = [s mutableCopy];
        NSDictionary *attrs = m.length ? [m attributesAtIndex:0 effectiveRange:NULL] : @{};
        NSMutableDictionary *a2 = [attrs mutableCopy];
        UIFont *f = attrs[NSFontAttributeName];
        if (f) a2[NSFontAttributeName] = [UIFont italicSystemFontOfSize:f.pointSize];
        [m appendAttributedString:[[NSAttributedString alloc] initWithString:extra attributes:a2]];
        return m;
    } @catch (__unused id e) { return s; }
}

#pragma mark - the list in settings

@interface M26UnsentVC : UITableViewController <QLPreviewControllerDataSource>
@property (nonatomic, strong) NSMutableArray *rows;
@property (nonatomic, strong) NSArray *preview;
@end
@implementation M26UnsentVC
- (void)viewDidLoad {
    [super viewDidLoad]; self.title = @"Unsent Messages"; self.rows = [UnsentRows() mutableCopy];
    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithImage:[UIImage systemImageNamed:@"doc.text.magnifyingglass"] style:UIBarButtonItemStylePlain target:self action:@selector(showLog)];
}
- (NSInteger)tableView:(UITableView *)tv numberOfRowsInSection:(NSInteger)s { return MAX(1, self.rows.count); }
- (NSString *)tableView:(UITableView *)tv titleForFooterInSection:(NSInteger)s { return @"Messages people unsent after this was turned on. Tap one to copy it (or open what was attached), swipe to delete."; }
- (UITableViewCell *)tableView:(UITableView *)tv cellForRowAtIndexPath:(NSIndexPath *)ip {
    UITableViewCell *c = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:nil];
    if (!self.rows.count) { c.textLabel.text = @"No unsent messages yet"; c.textLabel.textColor = UIColor.secondaryLabelColor; return c; }
    NSDictionary *d = self.rows[ip.row];
    NSUInteger nf = [d[@"files"] count];
    NSString *t = [d[@"text"] length] ? d[@"text"] : nf ? [NSString stringWithFormat:@"📎 %lu attachment%@", (unsigned long)nf, nf == 1 ? @"" : @"s"] : @"(empty)";
    if ([d[@"text"] length] && nf) t = [t stringByAppendingFormat:@"  📎 %lu", (unsigned long)nf];
    c.textLabel.text = t; c.textLabel.numberOfLines = 4;
    NSDateFormatter *f = [NSDateFormatter new]; f.doesRelativeDateFormatting = YES; f.dateStyle = NSDateFormatterShortStyle; f.timeStyle = NSDateFormatterShortStyle;
    NSString *who = [d[@"who"] length] ? d[@"who"] : @"Someone";
    NSString *chat = [d[@"chat"] length] && ![d[@"chat"] isEqualToString:who] ? [NSString stringWithFormat:@" in %@", d[@"chat"]] : @"";
    c.detailTextLabel.text = [NSString stringWithFormat:@"%@%@ · unsent %@", who, chat, [f stringFromDate:[NSDate dateWithTimeIntervalSince1970:[d[@"unsentAt"] doubleValue]]]];
    c.detailTextLabel.textColor = UIColor.secondaryLabelColor;
    if (nf) c.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
    return c;
}
- (void)tableView:(UITableView *)tv didSelectRowAtIndexPath:(NSIndexPath *)ip {
    [tv deselectRowAtIndexPath:ip animated:YES];
    if (!self.rows.count) return;
    NSDictionary *d = self.rows[ip.row];
    NSMutableArray *urls = [NSMutableArray array];
    for (NSString *p in d[@"files"]) if ([[NSFileManager defaultManager] fileExistsAtPath:p]) [urls addObject:[NSURL fileURLWithPath:p]];
    if (urls.count) {
        self.preview = urls;
        QLPreviewController *q = [QLPreviewController new]; q.dataSource = self;
        [self presentViewController:q animated:YES completion:nil];
        return;
    }
    if ([d[@"text"] length]) { [UIPasteboard generalPasteboard].string = d[@"text"]; Toast(@"Copied", @"doc.on.doc.fill"); }
}
- (void)showLog {
    NSString *l = [NSString stringWithContentsOfFile:[UNSENT_DIR stringByAppendingPathComponent:@"log.txt"] encoding:NSUTF8StringEncoding error:nil] ?: @"(no log: the background part never ran)";
    UIAlertController *ac = [UIAlertController alertControllerWithTitle:@"Unsent log" message:[l substringFromIndex:l.length > 1500 ? l.length - 1500 : 0] preferredStyle:UIAlertControllerStyleAlert];
    [ac addAction:[UIAlertAction actionWithTitle:@"Copy" style:UIAlertActionStyleDefault handler:^(__unused UIAlertAction *a) { [UIPasteboard generalPasteboard].string = l; }]];
    [ac addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleCancel handler:nil]];
    [self presentViewController:ac animated:YES completion:nil];
}
- (NSInteger)numberOfPreviewItemsInPreviewController:(QLPreviewController *)c { return self.preview.count; }
- (id<QLPreviewItem>)previewController:(QLPreviewController *)c previewItemAtIndex:(NSInteger)i { return self.preview[i]; }
- (BOOL)tableView:(UITableView *)tv canEditRowAtIndexPath:(NSIndexPath *)ip { return self.rows.count > 0; }
- (void)tableView:(UITableView *)tv commitEditingStyle:(UITableViewCellEditingStyle)st forRowAtIndexPath:(NSIndexPath *)ip {
    UnsentRemove(self.rows[ip.row][@"guid"]);
    [self.rows removeObjectAtIndex:ip.row];
    [tv reloadData];
}
@end

#pragma mark - 2.1.2: how it works + "not working?" (Pro)

static NSString *UnsentLogText(void) { return [NSString stringWithContentsOfFile:[UNSENT_DIR stringByAppendingPathComponent:@"log.txt"] encoding:NSUTF8StringEncoding error:nil] ?: @""; }
// the background part (in imagent) writes "loaded in imagent" each time it starts
// 2.1.3: the log keeps only its last lines, so the "loaded" line can be gone even though everything works:
// a status file written at start, or any unsend / edit it handled, counts as running and watching too
static NSDictionary *UnsentStatus(void) { return [NSDictionary dictionaryWithContentsOfFile:[UNSENT_DIR stringByAppendingPathComponent:@"status.plist"]]; }
static BOOL UnsentServiceLoaded(void) {
    NSString *l = UnsentLogText();
    return UnsentStatus() != nil || [l containsString:@"loaded in imagent"] || [l containsString:@"edit command:"] || [l containsString:@"retract mark:"];
}
static BOOL UnsentServiceHooked(void) {
    NSDictionary *st = UnsentStatus();
    if (st) return [st[@"hooked"] boolValue];
    NSString *l = UnsentLogText();
    NSRange r = [l rangeOfString:@"loaded in imagent" options:NSBackwardsSearch];
    if (r.location != NSNotFound) return [[l substringFromIndex:r.location] containsString:@"hooked edit commands"] || [[l substringFromIndex:r.location] containsString:@"edit command:"];
    return [l containsString:@"edit command:"];
}

@interface M26UnsentHelpVC : UITableViewController
@end
@implementation M26UnsentHelpVC
- (void)viewDidLoad { [super viewDidLoad]; self.title = @"Keep Unsent Messages"; }
- (void)viewWillAppear:(BOOL)a { [super viewWillAppear:a]; [self.tableView reloadData]; }
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tv { return 4; }
- (NSArray *)steps {
    return @[@[@"1.circle.fill", @"Turn it on first", @"Only messages unsent after the switch is on can be kept. Anything unsent before that is already gone."],
             @[@"2.circle.fill", @"Someone unsends a message", @"When a person unsends an iMessage they sent you, Messages26 saves it right before iOS wipes it."],
             @[@"3.circle.fill", @"Read it in the chat", @"Under \"… unsent a message\" you'll see what it said, in italics."],
             @[@"4.circle.fill", @"Photos, videos and files too", @"Attachments they unsend are kept. Open them from Messages26 settings → Keep Unsent Messages → Unsent Messages."]];
}
- (NSArray *)checks {
    BOOL pro = ProUnlocked(), on = Opt(@"keepunsent"), loaded = UnsentServiceLoaded(), hooked = UnsentServiceHooked();
    BOOL flag = [[NSFileManager defaultManager] fileExistsAtPath:[UNSENT_DIR stringByAppendingPathComponent:@"on"]];
    return @[@[@(pro), @"Messages26 Pro is active", pro ? @"Your key is unlocked on this iPhone." : @"Keep Unsent is a Pro feature: unlock Pro in Messages26 settings."],
             @[@(on && flag), @"The switch is on", on && flag ? @"The background part has been told to keep unsends." : @"Turn on Keep Unsent Messages (if it's on, turn it off and on once)."],
             @[@(loaded), @"The background part is running", loaded ? @"It loaded inside the Messages service." : @"It hasn't started yet: do step 1 under \"Not working?\" below."],
             @[@(hooked), @"It's watching for unsends", hooked ? @"Ready." : (loaded ? @"It started but couldn't find iOS's unsend code: send nano the log." : @"Waiting for the background part.")]];
}
- (NSArray *)fixes {
    return @[@"Restart the Messages service: open Sileo, find Messages26 and tap Reinstall. Installing restarts it (a respring alone doesn't). A userspace reboot from your jailbreak app works too.",
             @"Make sure it's an iMessage (blue bubble). Green SMS messages can't be unsent, so there's nothing to keep.",
             @"Your own messages aren't kept, only ones other people unsend to you.",
             @"Ask them to send and unsend a test message now, with Messages closed or open. Then check Unsent Messages.",
             @"Still nothing? Tap \"Copy Log\" below and send it to nano."];
}
- (NSString *)tableView:(UITableView *)tv titleForHeaderInSection:(NSInteger)s { return @[@"How it works", @"Status", @"Not working?", @""][s]; }
- (NSString *)tableView:(UITableView *)tv titleForFooterInSection:(NSInteger)s { return s == 1 ? @"Green checks mean that part is working." : nil; }
- (NSInteger)tableView:(UITableView *)tv numberOfRowsInSection:(NSInteger)s { return s == 0 ? self.steps.count : s == 1 ? self.checks.count : s == 2 ? self.fixes.count : 2; }
- (UITableViewCell *)tableView:(UITableView *)tv cellForRowAtIndexPath:(NSIndexPath *)ip {
    UITableViewCell *c = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:nil];
    c.selectionStyle = UITableViewCellSelectionStyleNone;
    c.textLabel.numberOfLines = 0; c.detailTextLabel.numberOfLines = 0; c.detailTextLabel.textColor = UIColor.secondaryLabelColor;
    if (ip.section == 0) {
        NSArray *r = self.steps[ip.row];
        c.imageView.image = [UIImage systemImageNamed:r[0]]; c.imageView.tintColor = UIColor.systemRedColor;
        c.textLabel.text = r[1]; c.textLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightSemibold]; c.detailTextLabel.text = r[2];
    } else if (ip.section == 1) {
        NSArray *r = self.checks[ip.row]; BOOL ok = [r[0] boolValue];
        c.imageView.image = [UIImage systemImageNamed:ok ? @"checkmark.circle.fill" : @"xmark.circle.fill"];
        c.imageView.tintColor = ok ? UIColor.systemGreenColor : UIColor.systemOrangeColor;
        c.textLabel.text = r[1]; c.textLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightSemibold]; c.detailTextLabel.text = r[2];
    } else if (ip.section == 2) {
        c.imageView.image = [UIImage systemImageNamed:[NSString stringWithFormat:@"%ld.circle", (long)ip.row + 1]]; c.imageView.tintColor = UIColor.systemBlueColor;
        c.textLabel.text = self.fixes[ip.row]; c.textLabel.font = [UIFont systemFontOfSize:15];
    } else {
        c.selectionStyle = UITableViewCellSelectionStyleDefault;
        c.textLabel.text = ip.row == 0 ? @"Open Sileo to Reinstall" : @"Copy Log";
        c.textLabel.textColor = UIColor.systemBlueColor; c.textLabel.textAlignment = NSTextAlignmentCenter;
    }
    return c;
}
- (void)tableView:(UITableView *)tv didSelectRowAtIndexPath:(NSIndexPath *)ip {
    [tv deselectRowAtIndexPath:ip animated:YES];
    if (ip.section != 3) return;
    if (ip.row == 0) {
        NSURL *u = [NSURL URLWithString:@"sileo://package/com.nano.messages26"];
        [[UIApplication sharedApplication] openURL:u options:@{} completionHandler:^(BOOL ok) {
            if (!ok) [[UIApplication sharedApplication] openURL:[NSURL URLWithString:@"sileo://"] options:@{} completionHandler:nil];
        }];
    } else {
        NSString *l = UnsentLogText();
        [UIPasteboard generalPasteboard].string = l.length ? l : @"(no log: the background part never ran)";
        Toast(@"Log copied", @"doc.on.doc.fill");
    }
}
@end

// tells M26Keeper (in imagent) whether to keep unsends
static void UnsentSyncFlag(void) {
    NSFileManager *fm = [NSFileManager defaultManager];
    [fm createDirectoryAtPath:UNSENT_DIR withIntermediateDirectories:YES attributes:nil error:nil];
    NSString *f = [UNSENT_DIR stringByAppendingPathComponent:@"on"];
    if (Opt(@"keepunsent") && ProUnlocked()) { if (![fm fileExistsAtPath:f]) [@"1" writeToFile:f atomically:YES encoding:NSUTF8StringEncoding error:nil]; }
    else [fm removeItemAtPath:f error:nil];
}
static void StartUnsent(void) {
    ProMigrate();
    UnsentSyncFlag();
    Class R = NSClassFromString(@"CKMessageRetractionChatItem");
    SEL s = NSSelectorFromString(@"_loadTranscriptTextWithRetractionUnsupportedCount:unsupportedNames:isFromMe:isFailedRetraction:senderName:");
    if (R && class_getInstanceMethod(R, s)) MSHookMessageEx(R, s, (IMP)RetractText, (IMP *)&origRetractText);
}
