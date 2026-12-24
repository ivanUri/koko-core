//! Minimal V8 inspector ABI exports for the standalone WebIDL artifact.
//!
//! The pinned libc_v8 archive contains the inspector bridge object even when
//! the embedding application does not enable CDP. Keep these symbols local to
//! the V8-only test/link seam; the browser build supplies the full Inspector
//! implementation.

const v8 = @import("v8").c;

pub export fn v8_inspector__Client__IMPL__valueSubtype(
    _: *v8.InspectorClientImpl,
    _: *const v8.Value,
) callconv(.c) [*c]const u8 {
    return null;
}

pub export fn v8_inspector__Client__IMPL__descriptionForValueSubtype(
    _: *v8.InspectorClientImpl,
    _: *const v8.Context,
    _: *const v8.Value,
) callconv(.c) [*c]const u8 {
    return null;
}

pub export fn v8_inspector__Client__IMPL__generateUniqueId(
    _: *v8.InspectorClientImpl,
    _: *anyopaque,
) callconv(.c) i64 {
    return 0;
}

pub export fn v8_inspector__Client__IMPL__runMessageLoopOnPause(
    _: *v8.InspectorClientImpl,
    _: *anyopaque,
    _: c_int,
) callconv(.c) void {}

pub export fn v8_inspector__Client__IMPL__quitMessageLoopOnPause(
    _: *v8.InspectorClientImpl,
    _: *anyopaque,
) callconv(.c) void {}

pub export fn v8_inspector__Client__IMPL__runIfWaitingForDebugger(
    _: *v8.InspectorClientImpl,
    _: *anyopaque,
    _: c_int,
) callconv(.c) void {}

pub export fn v8_inspector__Client__IMPL__consoleAPIMessage(
    _: *v8.InspectorClientImpl,
    _: *anyopaque,
    _: c_int,
    _: v8.MessageErrorLevel,
    _: *v8.StringView,
    _: *v8.StringView,
    _: c_uint,
    _: c_uint,
    _: *v8.StackTrace,
) callconv(.c) void {}

pub export fn v8_inspector__Client__IMPL__ensureDefaultContextInGroup(
    _: *v8.InspectorClientImpl,
    _: *anyopaque,
) callconv(.c) ?*const v8.Context {
    return null;
}

pub export fn v8_inspector__Channel__IMPL__sendResponse(
    _: *v8.InspectorChannelImpl,
    _: *anyopaque,
    _: c_int,
    _: [*c]u8,
    _: usize,
) callconv(.c) void {}

pub export fn v8_inspector__Channel__IMPL__sendNotification(
    _: *v8.InspectorChannelImpl,
    _: *anyopaque,
    _: [*c]u8,
    _: usize,
) callconv(.c) void {}

pub export fn v8_inspector__Channel__IMPL__flushProtocolNotifications(
    _: *v8.InspectorChannelImpl,
    _: *anyopaque,
) callconv(.c) void {}
