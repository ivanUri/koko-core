// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as
// published by the Free Software Foundation, either version 3 of the
// License, or (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
// GNU Affero General Public License for more details.
//
// You should have received a copy of the GNU Affero General Public License
// along with this program.  If not, see <https://www.gnu.org/licenses/>.

const std = @import("std");

const js = @import("../../../js/js.zig");

const ReadableStream = @import("ReadableStream.zig");
const ReadableStreamDefaultReader = @import("ReadableStreamDefaultReader.zig");

const log = @import("../../../../support/log.zig");
const Execution = js.Execution;
const IS_DEBUG = @import("builtin").optimize == .debug;

const ReadableStreamDefaultController = @This();

pub const Chunk = union(enum) {
    // the order matters, sorry.
    uint8array: js.TypedArray(u8),
    string: []const u8,
    js_value: js.Value.Global,
    /// Bytes from Execution.byte_pool, owned by whoever holds the chunk and
    /// released once converted to a JS value or discarded.
    pooled: []const u8,

    pub fn dupe(self: Chunk, allocator: std.mem.Allocator) !Chunk {
        return switch (self) {
            .string => |str| .{ .string = try allocator.dupe(u8, str) },
            .uint8array => |arr| .{ .uint8array = try arr.dupe(allocator) },
            .js_value => |val| .{ .js_value = val },
            .pooled => |bytes| .{ .uint8array = .{ .values = try allocator.dupe(u8, bytes) } },
        };
    }
};

_stream: *ReadableStream,
_execution: *const Execution,
_arena: std.mem.Allocator,
_queue: std.ArrayList(Chunk),
_pending_reads: std.ArrayList(js.PromiseResolver.Global),
_high_water_mark: u32,

pub fn init(stream: *ReadableStream, high_water_mark: u32, exec: *const Execution) !*ReadableStreamDefaultController {
    return exec._factory.create(ReadableStreamDefaultController{
        ._queue = .empty,
        ._stream = stream,
        ._execution = exec,
        ._arena = exec.arena,
        ._pending_reads = .empty,
        ._high_water_mark = high_water_mark,
    });
}

pub fn addPendingRead(self: *ReadableStreamDefaultController) !js.Promise {
    const resolver = self._execution.context.local.?.createPromiseResolver();
    try self._pending_reads.append(self._arena, try resolver.persist());
    return resolver.promise();
}

pub fn enqueue(self: *ReadableStreamDefaultController, chunk: Chunk) !void {
    return self.enqueueInternal(chunk, false);
}

/// Enqueue bytes taken from Execution.byte_pool, without copying them again.
/// The controller owns them from this call on, including when it fails.
pub fn enqueuePooled(self: *ReadableStreamDefaultController, bytes: []const u8) !void {
    const chunk: Chunk = .{ .pooled = bytes };
    const delivering = self._pending_reads.items.len > 0;
    self.enqueueInternal(chunk, true) catch |err| {
        self.releaseChunk(chunk);
        return err;
    };
    // A pending read has copied the bytes into its JS value.
    if (delivering) self.releaseChunk(chunk);
}

pub fn releaseChunk(self: *ReadableStreamDefaultController, chunk: Chunk) void {
    switch (chunk) {
        .pooled => |bytes| self._execution.byte_pool.release(bytes),
        else => {},
    }
}

/// Drop everything queued but not read.
pub fn clearQueue(self: *ReadableStreamDefaultController) void {
    for (self._queue.items) |chunk| self.releaseChunk(chunk);
    self._queue.clearRetainingCapacity();
}

fn enqueueInternal(self: *ReadableStreamDefaultController, chunk: Chunk, owned: bool) !void {
    if (self._stream._state != .readable or self._stream._close_requested) {
        return error.StreamNotReadable;
    }

    const exec = self._execution;
    if (self._pending_reads.items.len == 0) {
        const queued_chunk = if (owned) chunk else try chunk.dupe(self._arena);
        try self._queue.append(self._arena, queued_chunk);
        return self._stream.callPullIfNeeded();
    }

    // I know, this is ouch! But we expect to have very few (if any)
    // pending reads.
    const resolver = self._pending_reads.orderedRemove(0);
    const result = ReadableStreamDefaultReader.ReadResult{
        .done = false,
        .value = .fromChunk(chunk),
    };

    var ls: js.Local.Scope = undefined;
    exec.context.localScope(&ls);
    defer ls.deinit();

    ls.toLocal(resolver).resolve("stream enqueue", result);
    try self._stream.callPullIfNeeded();
}

/// Enqueue a raw JS value, preserving its type (number, bool, object, etc.).
/// Used by the JS-facing API; internal Zig callers should use enqueue(Chunk).
pub fn enqueueValue(self: *ReadableStreamDefaultController, value: js.Value) !void {
    if (self._stream._state != .readable or self._stream._close_requested) {
        return error.StreamNotReadable;
    }

    const exec = self._execution;
    if (self._pending_reads.items.len == 0) {
        const persisted = try value.persist();
        try self._queue.append(self._arena, .{ .js_value = persisted });
        return self._stream.callPullIfNeeded();
    }

    const resolver = self._pending_reads.orderedRemove(0);
    const persisted = try value.persist();
    const result = ReadableStreamDefaultReader.ReadResult{
        .done = false,
        .value = .{ .js_value = persisted },
    };

    var ls: js.Local.Scope = undefined;
    exec.context.localScope(&ls);
    defer ls.deinit();

    ls.toLocal(resolver).resolve("stream enqueue value", result);
    try self._stream.callPullIfNeeded();
}

pub fn close(self: *ReadableStreamDefaultController) !void {
    if (self._stream._state != .readable or self._stream._close_requested) {
        return error.StreamNotReadable;
    }

    self._stream._close_requested = true;
    if (self._queue.items.len != 0) return;
    try self.finishClose();
}

fn finishClose(self: *ReadableStreamDefaultController) !void {
    self._stream._close_requested = false;
    self._stream._state = .closed;
    // Resolve all pending reads with done=true
    const result = ReadableStreamDefaultReader.ReadResult{
        .done = true,
        .value = .empty,
    };

    const exec = self._execution;
    var ls: js.Local.Scope = undefined;
    exec.context.localScope(&ls);
    defer ls.deinit();

    for (self._pending_reads.items) |resolver| {
        ls.toLocal(resolver).resolve("stream close", result);
    }

    self._pending_reads.clearRetainingCapacity();
    self._stream.notifyClosed(exec);
}

pub fn doErrorValue(self: *ReadableStreamDefaultController, value: js.Value) !void {
    if (self._stream._state != .readable) return;
    self._stream._stored_error_value = try value.persist();
    return self.doError("Stream errored");
}

pub fn doError(self: *ReadableStreamDefaultController, err: []const u8) !void {
    if (self._stream._state != .readable) {
        return;
    }

    self._stream._state = .errored;
    self._stream._close_requested = false;
    self.clearQueue();
    self._stream._stored_error = try self._arena.dupe(u8, err);

    const exec = self._execution;
    // Context may already be destroyed during navigation abort of in-flight
    // fetch streams. Mark errored in Zig state; skip V8 reject if unenterable.
    if (!exec.canEnterJs(.allow_draining)) {
        self._pending_reads.clearRetainingCapacity();
        return;
    }
    var ls: js.Local.Scope = undefined;
    if (!exec.context.tryLocalScope(&ls)) {
        self._pending_reads.clearRetainingCapacity();
        return;
    }
    defer ls.deinit();

    for (self._pending_reads.items) |resolver| {
        self._stream.rejectStored(ls.toLocal(resolver));
    }
    self._pending_reads.clearRetainingCapacity();
    self._stream.notifyErrored(exec);
}

pub fn dequeue(self: *ReadableStreamDefaultController) ?Chunk {
    if (self._queue.items.len == 0) {
        return null;
    }
    const chunk = self._queue.orderedRemove(0);

    if (self._queue.items.len == 0 and self._stream._close_requested) {
        self.finishClose() catch |err| {
            log.warn(.js, "ReadableStream finish close", .{ .err = err });
        };
    } else {
        // After dequeueing, we may need to pull more data.
        self._stream.callPullIfNeeded() catch {};
    }

    return chunk;
}

pub fn getDesiredSize(self: *const ReadableStreamDefaultController) ?i32 {
    if (self._stream._close_requested) return 0;
    switch (self._stream._state) {
        .errored => return null,
        .closed => return 0,
        .readable => {
            const queue_size: i32 = @intCast(self._queue.items.len);
            const hwm: i32 = @intCast(self._high_water_mark);
            return hwm - queue_size;
        },
    }
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(ReadableStreamDefaultController);

    pub const Meta = struct {
        pub const name = "ReadableStreamDefaultController";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const enqueue = bridge.function(enqueueArgument, .{});
    fn enqueueArgument(self: *ReadableStreamDefaultController, value: ?js.Value, exec: *js.Execution) !void {
        const local = exec.context.local.?;
        return self.enqueueValue(value orelse js.Value{ .local = local, .handle = local.isolate.initUndefined() });
    }
    pub const close = bridge.function(ReadableStreamDefaultController.close, .{});
    pub const @"error" = bridge.function(errorArgument, .{});
    fn errorArgument(self: *ReadableStreamDefaultController, value: ?js.Value, exec: *js.Execution) !void {
        const local = exec.context.local.?;
        return self.doErrorValue(value orelse js.Value{ .local = local, .handle = local.isolate.initUndefined() });
    }
    pub const desiredSize = bridge.accessor(ReadableStreamDefaultController.getDesiredSize, null, .{});
};
