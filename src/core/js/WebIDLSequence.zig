//! Native WebIDL sequence conversion over the ECMAScript iterator protocol.
//! Conversion owns no persistent handles. Call-arena data must be copied
//! before the native API stores it. Never convert an iterable twice.
const std = @import("std");
const js = @import("js.zig");
const Runtime = @import("WebIDLRuntimeAdapter.zig");

pub fn iteratorMethod(input: js.Value) !?js.Value {
    const handle = try Runtime.iteratorMethod(input.local.isolate.handle, input.local.handle, input.handle) orelse return null;
    return .{ .local = input.local, .handle = handle };
}

fn callNoArgs(method: js.Value, receiver: js.Value) !js.Value {
    if (!method.isFunction()) return error.TypeError;
    const handle = try Runtime.callNoArgs(method.local.handle, method.handle, receiver.handle);
    return .{ .local = method.local, .handle = handle };
}

// IteratorClose after abrupt member conversion: preserve the original throw
// even when reading/calling return throws. Do not close after normal completion.
fn closeAfterFailure(iterator: js.Value) void {
    var caught: js.TryCatch = undefined;
    caught.init(iterator.local);
    defer caught.deinit();
    const method = iterator.toObject().get("return") catch return;
    if (method.isNullOrUndefined()) return;
    _ = callNoArgs(method, iterator) catch return;
}

fn convertElement(comptime T: type, value: js.Value, iterator: js.Value, iterator_closed: *bool) !T {
    var caught: js.TryCatch = undefined;
    caught.init(value.local);
    const converted = value.toZig(T) catch |err| {
        const exception = caught.exceptionValue();
        caught.deinit();
        closeAfterFailure(iterator);
        iterator_closed.* = true;
        if (exception) |ex| {
            value.local.ctx.pending_callback_exception = true;
            js.Caller.throwViaJsRethrowHelper(value.local, ex);
            return error.JsException;
        }
        return err;
    };
    caught.deinit();
    return converted;
}

pub fn fromMethod(comptime T: type, input: js.Value, method: js.Value) ![]const T {
    const iterator = try callNoArgs(method, input);
    if (!iterator.isObject()) return error.TypeError;
    const next = try iterator.toObject().get("next");
    if (!next.isFunction()) return error.TypeError;
    const allocator = input.local.call_arena;
    var items: std.ArrayList(T) = .empty;
    errdefer items.deinit(allocator);
    var completed = false;
    var iterator_closed = false;
    defer {
        if (!completed and !iterator_closed) closeAfterFailure(iterator);
    }
    while (true) {
        const step = try callNoArgs(next, iterator);
        if (!step.isObject()) return error.TypeError;
        const obj = step.toObject();
        if ((try obj.get("done")).toBool()) break;
        const value = try obj.get("value");
        const element = try convertElement(T, value, iterator, &iterator_closed);
        try items.append(allocator, element);
    }
    completed = true;
    return items.toOwnedSlice(allocator);
}

pub fn Argument(comptime T: type) type {
    return struct {
        values: []const T,
        pub const webidl_sequence_argument = true;

        pub fn fromValue(input: js.Value) !@This() {
            const method = try iteratorMethod(input) orelse return error.TypeError;
            return .{ .values = try fromMethod(T, input, method) };
        }
    };
}

pub fn isArgument(comptime T: type) bool {
    return @typeInfo(T) == .@"struct" and @hasDecl(T, "webidl_sequence_argument");
}
