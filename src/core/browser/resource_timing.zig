//! Feeds completed requests into the Performance Timeline of the document that
//! made them (Resource Timing and Navigation Timing).

const std = @import("std");
const log = @import("../../support/log.zig");
const Notification = @import("../../runtime/Notification.zig");

const Frame = @import("Frame.zig");
const Session = @import("Session.zig");
const Performance = @import("../webapi/modules/performance-timeline/Performance.zig");

pub fn onRequestDone(ctx: *anyopaque, data: *const Notification.RequestDone) !void {
    const session: *Session = @ptrCast(@alignCast(ctx));
    const params = &data.request.params;
    const timing = data.timing orelse return;

    // A notification can be shared by several sessions.
    if (params.cookie_jar) |jar| {
        if (jar != &session.cookie_jar) return;
    }

    // Worker requests have their own frame ids and no window timeline. The
    // loader id rejects loads started by a document that has been replaced.
    const frame = session.findFrameByFrameId(params.frame_id) orelse return;
    if (params.loader_id != frame._loader_id) return;

    const encoded = if (data.content_length > 0) data.content_length else timing.decoded_size;

    if (params.resource_type == .document) {
        if (frame.canRunOwnedScheduler()) {
            const info = describe(frame, params.url, timing, encoded);
            frame.window._performance.completeNavigationEntry(info);
        }
        // A nested document is also a resource of the embedding document.
        if (frame.parent) |parent| {
            record(parent, params.url, "iframe", timing, encoded);
        }
        return;
    }

    record(frame, params.url, switch (params.resource_type) {
        .script => "script",
        .stylesheet => "link",
        .image => "img",
        .fetch => "fetch",
        .xhr => "xmlhttprequest",
        .beacon => "beacon",
        .worker, .document => "other",
    }, timing, encoded);
}

fn record(frame: *Frame, url: [:0]const u8, initiator: []const u8, timing: *const Notification.TransferTiming, encoded: usize) void {
    if (!frame.canRunOwnedScheduler()) return;
    var info = describe(frame, url, timing, encoded);
    info.initiator_type = initiator;
    frame.window._performance.addResourceEntry(url, info, frame) catch |err| {
        log.warn(.frame, "resource timing entry", .{ .err = err });
    };
}

/// Times are relative to the receiving document's time origin. Strings are
/// still borrowed from the request.
fn describe(frame: *Frame, url: [:0]const u8, timing: *const Notification.TransferTiming, encoded: usize) Performance.ResourceInfo {
    const performance = &frame.window._performance;
    const start = performance.relativeTime(timing.start_us);
    return .{
        .start_time = start,
        .response_start = if (timing.response_start_us == 0) start else performance.relativeTime(timing.response_start_us),
        .response_end = performance.now(),
        .response_status = timing.status,
        .encoded_body_size = @floatFromInt(encoded),
        .decoded_body_size = @floatFromInt(timing.decoded_size),
        .next_hop_protocol = timing.protocol,
        .content_type = timing.content_type,
        .content_encoding = timing.content_encoding,
        .timing_allowed = frame.isSameOrigin(url) or allows(timing.timing_allow_origin, frame.origin),
    };
}

/// The Timing-Allow-Origin check.
fn allows(header: []const u8, origin: ?[]const u8) bool {
    var values = std.mem.splitScalar(u8, header, ',');
    while (values.next()) |raw| {
        const value = std.mem.trim(u8, raw, " \t");
        if (std.mem.eql(u8, value, "*")) return true;
        if (origin) |o| {
            if (std.mem.eql(u8, value, o)) return true;
        }
    }
    return false;
}
