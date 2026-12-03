//! Borrowed, synchronous embedder facade. The host owns App, Network,
//! Browser and Session, runs the network loop and keeps the session alive.
//! Do not call from V8 callbacks or share across threads.
const CoreSession = @import("../core/browser/Session.zig");
pub const Page = @import("Frame.zig").Frame;

pub const Runtime = struct {
    session: *CoreSession,

    pub fn init(session: *CoreSession) Runtime {
        return .{ .session = session };
    }

    pub fn newPage(self: Runtime) !Page {
        if (self.session.hasPage() or self.session.pendingPage() != null) return error.PageAlreadyExists;
        if (self.session.navigationCritical()) return error.EngineBusy;
        const frame = try self.session.createPage();
        return .{ .session = self.session, .frame_id = frame.frameId() };
    }

    pub fn currentPage(self: Runtime) ?Page {
        const page = self.session.currentPage() orelse return null;
        return .{ .session = self.session, .frame_id = page.frame.frameId() };
    }
};
