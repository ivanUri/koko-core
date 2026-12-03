//! Borrowed host browser adapter. No independent isolate or App ownership.
const CoreBrowser = @import("../core/browser/Browser.zig");
const Runtime = @import("Runtime.zig").Runtime;

pub const Browser = struct {
    browser: *CoreBrowser,

    pub fn init(browser: *CoreBrowser) Browser {
        return .{ .browser = browser };
    }

    pub fn currentSession(self: Browser) ?Runtime {
        if (self.browser.session) |*session| return Runtime.init(session);
        return null;
    }
};
