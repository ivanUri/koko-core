//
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
const js = @import("../../js/js.zig");

const WritableStreamDefaultWriter = @import("WritableStreamDefaultWriter.zig");
const WritableStreamDefaultController = @import("WritableStreamDefaultController.zig");
const TransformStream = @import("TransformStream.zig");

const Execution = js.Execution;

const WritableStream = @This();

pub const State = enum {
    writable,
    closed,
    errored,
};

_state: State,
_writer: ?*WritableStreamDefaultWriter,
_controller: *WritableStreamDefaultController,
_stored_error: ?[]const u8,
_write_fn: ?js.Function.Global,
_close_fn: ?js.Function.Global,
_abort_fn: ?js.Function.Global = null,
_transform_stream: ?*TransformStream,
_execution: *const Execution,
_pending: std.ArrayList(Operation) = .empty,
_running: bool = false,
_started: bool = true,
_close_queued: bool = false,
_stored_error_value: ?js.Value.Global = null,
_closed_resolver: ?js.PromiseResolver.Global = null,
_ready_resolver: ?js.PromiseResolver.Global = null,

const Operation = struct {
    kind: union(enum) { write: js.Value.Temp, close },
    resolver: js.PromiseResolver.Global,
};

const UnderlyingSink = struct {
    start: ?js.Function = null,
    write: ?js.Function.Global = null,
    close: ?js.Function.Global = null,
    abort: ?js.Function.Global = null,
    type: ?[]const u8 = null,
};

pub fn init(sink_: ?UnderlyingSink, exec: *const Execution) !*WritableStream {
    const self = try exec._factory.create(WritableStream{
        ._state = .writable,
        ._execution = exec,
        ._writer = null,
        ._controller = undefined,
        ._stored_error = null,
        ._write_fn = null,
        ._close_fn = null,
        ._transform_stream = null,
    });

    self._controller = try WritableStreamDefaultController.init(self, exec);

    if (sink_) |sink| {
        self._write_fn = sink.write;
        self._close_fn = sink.close;
        self._abort_fn = sink.abort;
        if (sink.start) |start| {
            self._started = false;
            const local = exec.context.local.?;
            const result = try start.call(js.Value, .{self._controller});
            const promise = try local.resolvePromise(result);
            _ = try promise.thenAndCatch(local.newCallback(onStartFulfilled, self), local.newCallback(onRejected, self));
        }
    }

    return self;
}

pub fn initForTransform(transform_stream: *TransformStream, exec: *const Execution) !*WritableStream {
    const self = try exec._factory.create(WritableStream{
        ._state = .writable,
        ._execution = exec,
        ._writer = null,
        ._controller = undefined,
        ._stored_error = null,
        ._write_fn = null,
        ._close_fn = null,
        ._transform_stream = transform_stream,
    });

    self._controller = try WritableStreamDefaultController.init(self, exec);
    return self;
}

pub fn getWriter(self: *WritableStream, exec: *const Execution) !*WritableStreamDefaultWriter {
    if (self.getLocked()) {
        return error.TypeError;
    }

    const writer = try WritableStreamDefaultWriter.init(self, exec);
    self._writer = writer;
    return writer;
}

pub fn getLocked(self: *const WritableStream) bool {
    return self._writer != null;
}

pub fn writeChunk(self: *WritableStream, chunk: js.Value, exec: *const Execution) !void {
    if (self._state != .writable) return;

    if (self._transform_stream) |ts| {
        try ts.transformWrite(chunk, exec);
        return;
    }

    if (self._write_fn) |write_fn| {
        var ls: js.Local.Scope = undefined;
        exec.context.localScope(&ls);
        defer ls.deinit();

        try ls.toLocal(write_fn).call(void, .{ chunk, self._controller });
    }
}

pub fn closeStream(self: *WritableStream, exec: *const Execution) !void {
    if (self._state != .writable) return;
    self._state = .closed;

    if (self._transform_stream) |ts| {
        try ts.transformClose(exec);
        return;
    }

    if (self._close_fn) |close_fn| {
        var ls: js.Local.Scope = undefined;
        exec.context.localScope(&ls);
        defer ls.deinit();

        try ls.toLocal(close_fn).call(void, .{self._controller});
    }
}

// Public operations must reject while a writer owns the stream.
pub fn closeUnlocked(self: *WritableStream, exec: *const Execution) !js.Promise {
    if (self.getLocked()) return exec.context.local.?.rejectPromise(.{ .type_error = "WritableStream is locked" });
    return self.closeForWriter(exec);
}

pub fn writeForWriter(self: *WritableStream, chunk: js.Value, exec: *const Execution) !js.Promise {
    const local = exec.context.local.?;
    if (self._state != .writable or self._close_queued) return local.rejectPromise(.{ .type_error = "Stream is not writable" });
    const owned = try chunk.temp();
    errdefer owned.release();
    return self.enqueue(.{ .write = owned }, exec);
}

pub fn closeForWriter(self: *WritableStream, exec: *const Execution) !js.Promise {
    const local = exec.context.local.?;
    if (self._state != .writable or self._close_queued) return local.rejectPromise(.{ .type_error = "Stream is not writable" });
    self._close_queued = true;
    errdefer self._close_queued = false;
    return self.enqueue(.close, exec);
}

fn enqueue(self: *WritableStream, kind: @FieldType(Operation, "kind"), exec: *const Execution) !js.Promise {
    const local = exec.context.local.?;
    const resolver = local.createPromiseResolver();
    try self._pending.append(exec.arena, .{ .kind = kind, .resolver = try resolver.persist() });
    self.advance() catch self.failNative("Sink operation failed");
    return resolver.promise();
}

fn advance(self: *WritableStream) !void {
    if (!self._started or self._running or self._state != .writable or self._pending.items.len == 0) return;
    self._running = true;
    const local = self._execution.context.local.?;
    const op = self._pending.items[0];
    const result: js.Promise = switch (op.kind) {
        .write => |chunk| blk: {
            const value = chunk.local(local);
            if (self._transform_stream) |ts| break :blk try ts.transformWriteAsync(value, self._execution);
            if (self._write_fn) |callback| {
                break :blk try local.resolvePromise(try local.toLocal(callback).call(js.Value, .{ value, self._controller }));
            }
            break :blk try local.resolvePromise(.{});
        },
        .close => blk: {
            if (self._transform_stream) |ts| break :blk try ts.transformCloseAsync(self._execution);
            if (self._close_fn) |callback| {
                break :blk try local.resolvePromise(try local.toLocal(callback).call(js.Value, .{}));
            }
            break :blk try local.resolvePromise(.{});
        },
    };
    _ = try result.thenAndCatch(local.newCallback(onFulfilled, self), local.newCallback(onRejected, self));
}

fn onStartFulfilled(self: *WritableStream) void {
    self._started = true;
    self.advance() catch self.failNative("Sink operation failed");
}

fn onFulfilled(self: *WritableStream) void {
    if (!self._running or self._pending.items.len == 0 or self._state != .writable) return;
    const local = self._execution.context.local.?;
    const op = self._pending.orderedRemove(0);
    self._running = false;
    switch (op.kind) {
        .close => {
            self._state = .closed;
            if (self._closed_resolver) |resolver| {
                self._closed_resolver = null;
                local.toLocal(resolver).resolve("writer closed", {});
            }
        },
        .write => |chunk| chunk.release(),
    }
    local.toLocal(op.resolver).resolve("sink operation complete", {});
    if (self._pending.items.len == 0) {
        if (self._ready_resolver) |resolver| {
            self._ready_resolver = null;
            local.toLocal(resolver).resolve("writer ready", {});
        }
    }
    self.advance() catch self.failNative("Sink operation failed");
}

fn onRejected(self: *WritableStream, reason: js.Value) void {
    if (self._state != .writable) return;
    self._stored_error_value = reason.persist() catch null;
    if (self._transform_stream) |ts| ts._readable._controller.doErrorValue(reason) catch {};
    self.failNative("Sink operation rejected");
}

pub fn failNative(self: *WritableStream, message: []const u8) void {
    if (self._state != .writable) return;
    self._state = .errored;
    self._stored_error = message;
    self._running = false;
    if (self._transform_stream) |ts| ts._readable._controller.doError(message) catch {};
    const local = self._execution.context.local orelse return;
    for (self._pending.items) |op| {
        switch (op.kind) {
            .write => |chunk| chunk.release(),
            .close => {},
        }
        self.rejectStored(local.toLocal(op.resolver));
    }
    self._pending.clearRetainingCapacity();
    self.rejectWriterPromises();
}

fn rejectStored(self: *WritableStream, resolver: js.PromiseResolver) void {
    if (self._stored_error_value) |reason| {
        resolver.reject("sink error", resolver.local.toLocal(reason));
    } else {
        resolver.rejectError("sink error", .{ .type_error = self._stored_error orelse "Stream errored" });
    }
}

pub fn rejectWriterPromises(self: *WritableStream) void {
    const local = self._execution.context.local orelse return;
    if (self._closed_resolver) |resolver| {
        self._closed_resolver = null;
        self.rejectStored(local.toLocal(resolver));
    }
    if (self._ready_resolver) |resolver| {
        self._ready_resolver = null;
        self.rejectStored(local.toLocal(resolver));
    }
}

pub fn releaseWriter(self: *WritableStream) void {
    self._writer = null;
    const local = self._execution.context.local orelse return;
    if (self._closed_resolver) |resolver| {
        self._closed_resolver = null;
        local.toLocal(resolver).rejectError("writer released", .{ .type_error = "Writer has been released" });
    }
    if (self._ready_resolver) |resolver| {
        self._ready_resolver = null;
        local.toLocal(resolver).rejectError("writer released", .{ .type_error = "Writer has been released" });
    }
}

pub fn getClosedPromise(self: *WritableStream, exec: *const Execution) !js.Promise {
    const local = exec.context.local.?;
    if (self._state == .closed) return local.resolvePromise(.{});
    if (self._state == .errored) {
        const resolver = local.createPromiseResolver();
        self.rejectStored(resolver);
        return resolver.promise();
    }
    if (self._closed_resolver) |resolver| return local.toLocal(resolver).promise();
    const resolver = local.createPromiseResolver();
    self._closed_resolver = try resolver.persist();
    return resolver.promise();
}

pub fn getReadyPromise(self: *WritableStream, exec: *const Execution) !js.Promise {
    const local = exec.context.local.?;
    if (self._state == .errored) {
        const resolver = local.createPromiseResolver();
        self.rejectStored(resolver);
        return resolver.promise();
    }
    if (self._state == .closed or self._pending.items.len == 0) return local.resolvePromise(.{});
    if (self._ready_resolver) |resolver| return local.toLocal(resolver).promise();
    const resolver = local.createPromiseResolver();
    self._ready_resolver = try resolver.persist();
    return resolver.promise();
}

pub fn abortUnlocked(self: *WritableStream, reason: ?js.Value, exec: *const Execution) !js.Promise {
    if (self.getLocked()) return exec.context.local.?.rejectPromise(.{ .type_error = "WritableStream is locked" });
    return self.abortForWriter(reason, exec);
}

pub fn abortForWriter(self: *WritableStream, reason: ?js.Value, exec: *const Execution) !js.Promise {
    const local = exec.context.local.?;
    if (self._state != .writable) return local.resolvePromise(.{});
    if (reason) |value| self._stored_error_value = try value.persist();
    self.failNative("Stream aborted");
    if (self._transform_stream) |ts| {
        try ts._readable._controller.doError("Stream aborted");
    }
    if (self._abort_fn) |callback| {
        const value = (if (reason) |r| local.toLocal(callback).call(js.Value, .{r}) else local.toLocal(callback).call(js.Value, .{})) catch return local.rejectPromise(.{ .type_error = "Sink abort failed" });
        return local.resolvePromise(value);
    }
    return local.resolvePromise(.{});
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(WritableStream);

    pub const Meta = struct {
        pub const name = "WritableStream";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const constructor = bridge.constructor(WritableStream.init, .{});
    pub const getWriter = bridge.function(WritableStream.getWriter, .{});
    pub const close = bridge.function(WritableStream.closeUnlocked, .{});
    pub const @"abort" = bridge.function(WritableStream.abortUnlocked, .{});
    pub const locked = bridge.accessor(WritableStream.getLocked, null, .{});
};

pub fn registerTypes() []const type {
    return &.{
        WritableStream,
    };
}
