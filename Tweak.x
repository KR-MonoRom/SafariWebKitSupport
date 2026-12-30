#import <UIKit/UIKit.h>
#import <WebKit/WebKit.h>

%hook WKWebViewConfiguration

- (instancetype)init {
    self = %orig;
    if (self) {
        // Example: Enable inline media playback & modern WebKit preferences
        self.allowsInlineMediaPlayback = YES;
        if (@available(iOS 14.0, *)) {
            self.defaultWebpagePreferences.allowsContentJavaScript = YES;
        }
    }
    return self;
}

%end

%hook WKWebView

- (void)didMoveToWindow {
    %orig;
    if (self.window) {
        // Example: Force a newer Safari User-Agent on older iOS versions if needed
        // self.customUserAgent = @"Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Mobile/15E148 Safari/604.1";
    }
}

%end

%ctor {
    NSLog(@"[SafariWebKitSupport] Loaded into %@", [[NSBundle mainBundle] bundleIdentifier]);
}
