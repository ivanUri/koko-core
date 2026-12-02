const std = @import("std");

pub const Frame = struct {
    allocator: std.mem.Allocator,
    internal_frame: *@import("../core/browser/Frame.zig"),

    pub fn init(allocator: std.mem.Allocator, internal_frame: *@import("../core/browser/Frame.zig")) !*Frame {
        const self = try allocator.create(Frame);
        self.* = Frame{
            .allocator = allocator,
            .internal_frame = internal_frame,
        };
        return self;
    }

    pub fn goto(self: *Frame, url: []const u8) !void {
        // Implement goto via internal_frame
        _ = url;
        _ = self;
    }

    pub fn content(self: *Frame) ![]const u8 {
        // Return frame content
        _ = self;
        return "";
    }

    pub fn evalString(self: *Frame, code: []const u8) !void {
        // Evaluate JS
        _ = code;
        _ = self;
    }

    pub fn challengeStatus(self: *const Frame) @import("../core/challenge/Engine.zig").Report {
        return self.internal_frame.challengeReport();
    }

    pub const ChallengeLifecycle = @import("../core/challenge/Lifecycle.zig");

    pub fn challengeLifecycle(self: *const Frame) ChallengeLifecycle.Snapshot {
        return self.internal_frame.challengeLifecycleSnapshot();
    }

    pub fn beginManualVerification(self: *Frame, identity: ChallengeLifecycle.Identity, timeout_ms: u32) !ChallengeLifecycle.Snapshot {
        return self.internal_frame.beginManualVerification(identity, timeout_ms);
    }

    pub fn endManualVerification(self: *Frame, identity: ChallengeLifecycle.Identity, cancel: bool) !ChallengeLifecycle.Snapshot {
        return self.internal_frame.endManualVerification(identity, cancel);
    }

    pub fn deinit(self: *Frame) void {
        self.allocator.destroy(self);
    }
};
