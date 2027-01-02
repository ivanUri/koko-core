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

const ReadableStreamDefaultReader = @import("ReadableStreamDefaultReader.zig");
const ReadableStreamDefaultController = @import("ReadableStreamDefaultController.zig");
const WritableStream = @import("WritableStream.zig");

const log = @import("../../../../support/log.zig");
const Execution = js.Execution;
const IS_DEBUG = @import("builtin").optimize == .debug;

pub fn registerTypes() []const type {
    return &.{
        ReadableStream,
        AsyncIterator,
    };
}

const ReadableStream = @This();

pub const State = enum {
    readable,
    closed,
    errored,
};

_state: State,
_execution: *const Execution,
_reader: ?*ReadableStreamDefaultReader,
_controller: *ReadableStreamDefaultController,
_stored_error: ?[]const u8,
_stored_error_value: ?js.Value.Global = null,
/// HTML Streams close-requested flag. A close request does not transition the
/// stream to `closed` until every queued chunk has been consumed.
_close_requested: bool = false,
_closed_resolver: ?js.PromiseResolver.Global = null,
_pull_fn: ?js.Function.Global = null,
_pulling: bool = false,
_started: bool = true,
_pull_again: bool = false,
_cancel: ?Cancel = null,

const UnderlyingSource = struct {
    start: ?js.Function = null,
    pull: ?js.Function.Global = null,
    cancel: ?js.Function.Global = null,
    type: ?[]const u8 = null,
};

const QueueingStrategy = struct {
    size: ?js.Function = null,
    highWaterMark: u32 = 1,
};

pub fn init(src_: ?UnderlyingSource, strategy_: ?QueueingStrategy, exec: *const Execution) !*ReadableStream {
    const strategy: QueueingStrategy = strategy_ orelse .{};

    const self = try exec._factory.create(ReadableStream{
        ._execution = exec,
        ._state = .readable,
        ._reader = null,
        ._controller = undefined,
        ._stored_error = null,
    });

    self._controller = try ReadableStreamDefaultController.init(self, strategy.highWaterMark, exec);

    if (src_) |src| {
        if (src.cancel) |callback| {
            self._cancel = .{
                .callback = callback,
            };
        }

        self._pull_fn = src.pull;
        if (src.start) |start| {
            self._started = false;
            const local = exec.context.local.?;
            const result = try start.call(js.Value, .{self._controller});
            const promise = try local.resolvePromise(result);
            _ = try promise.thenAndCatch(local.newCallback(onStartFulfilled, self), local.newCallback(onStartRejected, self));
        } else {
            try self.callPullIfNeeded();
        }
    }

    return self;
}

pub fn initWithData(data: []const u8, exec: *const Execution) !*ReadableStream {
    const stream = try init(null, null, exec);

    // For Phase 1: immediately enqueue all data and close
    try stream._controller.enqueue(.{ .uint8array = .{ .values = data } });
    try stream._controller.close();

    return stream;
}

pub fn getReader(self: *ReadableStream, exec: *const Execution) !*ReadableStreamDefaultReader {
    if (self.getLocked()) {
        return error.TypeError;
    }

    const reader = try ReadableStreamDefaultReader.init(self, exec);
    self._reader = reader;
    return reader;
}

pub fn releaseReader(self: *ReadableStream) void {
    self._reader = null;
}

const IteratorOptions = struct { preventCancel: bool = false };

pub fn getAsyncIterator(self: *ReadableStream, options_: ?IteratorOptions, exec: *const Execution) !js.Value {
    const options = options_ orelse IteratorOptions{};
    const reader = try self.getReader(exec);
    errdefer reader.releaseLock();
    const run = try exec.context.local.?.compileFunction(@embedFile("iterator.js"), &.{ "reader", "preventCancel" }, &.{});
    return run.call(js.Value, .{ reader, options.preventCancel });
}

pub fn getLocked(self: *const ReadableStream) bool {
    return self._reader != null;
}

pub fn getClosedPromise(self: *ReadableStream, exec: *const Execution) !js.Promise {
    const local = exec.context.local.?;
    if (self._closed_resolver) |r| {
        return local.toLocal(r).promise();
    }
    return switch (self._state) {
        .closed => local.resolvePromise(.{}),
        .errored => self.rejectedPromise(local),
        .readable => blk: {
            var resolver = local.createPromiseResolver();
            self._closed_resolver = try resolver.persist();
            break :blk resolver.promise();
        },
    };
}

pub fn notifyClosed(self: *ReadableStream, exec: *const Execution) void {
    if (self._closed_resolver) |r| {
        var ls: js.Local.Scope = undefined;
        exec.context.localScope(&ls);
        defer ls.deinit();
        ls.toLocal(r).resolve("stream closed", {});
        self._closed_resolver = null;
    }
}

pub fn notifyErrored(self: *ReadableStream, exec: *const Execution) void {
    if (self._closed_resolver) |r| {
        var ls: js.Local.Scope = undefined;
        exec.context.localScope(&ls);
        defer ls.deinit();
        self.rejectStored(ls.toLocal(r));
        self._closed_resolver = null;
    }
}

pub fn rejectStored(self: *ReadableStream, resolver: js.PromiseResolver) void {
    if (self._stored_error_value) |reason| {
        resolver.reject("stream error", resolver.local.toLocal(reason));
    } else {
        resolver.rejectError("stream error", .{ .type_error = self._stored_error orelse "Stream errored" });
    }
}

pub fn rejectedPromise(self: *ReadableStream, local: *const js.Local) js.Promise {
    const resolver = local.createPromiseResolver();
    self.rejectStored(resolver);
    return resolver.promise();
}

pub fn callPullIfNeeded(self: *ReadableStream) !void {
    if (!self.shouldCallPull()) {
        return;
    }

    if (self._pulling) {
        self._pull_again = true;
        return;
    }

    self._pulling = true;
    errdefer {
        self._pulling = false;
        self._pull_again = false;
    }

    const exec = self._execution;
    if (comptime IS_DEBUG) {
        if (exec.context.local == null) {
            log.fatal(.bug, "null context scope", .{ .src = "ReadableStream.callPullIfNeeded", .url = exec.url.* });
            std.debug.assert(exec.context.local != null);
        }
    }

    const func = self._pull_fn orelse return;
    var ls: js.Local.Scope = undefined;
    exec.context.localScope(&ls);
    defer ls.deinit();
    const local = &ls.local;
    const result = local.toLocal(func).call(js.Value, .{self._controller}) catch {
        self._pulling = false;
        self._pull_again = false;
        return self._controller.doError("Source pull failed");
    };
    const promise = try local.resolvePromise(result);
    _ = try promise.thenAndCatch(local.newCallback(onPullFulfilled, self), local.newCallback(onPullRejected, self));
}

fn onStartFulfilled(self: *ReadableStream) void {
    self._started = true;
    self.callPullIfNeeded() catch {
        self._controller.doError("Source pull failed") catch {};
    };
}

fn onStartRejected(self: *ReadableStream, reason: js.Value) void {
    self._controller.doErrorValue(reason) catch {};
}

fn onPullFulfilled(self: *ReadableStream) void {
    self._pulling = false;
    if (self._pull_again) {
        self._pull_again = false;
        self.callPullIfNeeded() catch {
            self._controller.doError("Source pull failed") catch {};
        };
    }
}

fn onPullRejected(self: *ReadableStream, reason: js.Value) void {
    self._pulling = false;
    self._pull_again = false;
    self._controller.doErrorValue(reason) catch {};
}

fn shouldCallPull(self: *const ReadableStream) bool {
    if (self._state != .readable) {
        return false;
    }
    if (self._close_requested or !self._started) return false;

    if (self._pull_fn == null) {
        return false;
    }

    if (self._controller._pending_reads.items.len != 0) return true;
    const desired_size = self._controller.getDesiredSize() orelse return false;
    return desired_size > 0;
}

pub fn cancelUnlocked(self: *ReadableStream, reason: ?js.Value, exec: *const Execution) !js.Promise {
    if (self.getLocked()) return exec.context.local.?.rejectPromise(.{ .type_error = "ReadableStream is locked" });
    return self.cancel(reason, exec);
}

pub fn cancel(self: *ReadableStream, reason: ?js.Value, exec: *const Execution) !js.Promise {
    const local = exec.context.local.?;

    if (self._state == .errored) return self.rejectedPromise(local);
    if (self._state != .readable) {
        if (self._cancel) |c| {
            if (c.resolver) |r| {
                return local.toLocal(r).promise();
            }
        }
        return local.resolvePromise(.{});
    }

    if (self._cancel == null) {
        self._cancel = Cancel{};
    }

    var c = &self._cancel.?;
    var resolver = blk: {
        if (c.resolver) |r| {
            break :blk local.toLocal(r);
        }
        var temp = local.createPromiseResolver();
        c.resolver = try temp.persist();
        break :blk temp;
    };

    // Close before invoking user code, so reentrant cancellation is safe.
    self._state = .closed;
    self._close_requested = false;
    self._controller.clearQueue();

    const result = ReadableStreamDefaultReader.ReadResult{
        .done = true,
        .value = .empty,
    };
    for (self._controller._pending_reads.items) |r| {
        local.toLocal(r).resolve("stream cancelled", result);
    }
    self._controller._pending_reads.clearRetainingCapacity();
    self.notifyClosed(exec);
    if (c.callback) |cb| {
        const func = local.toLocal(cb);
        const value = (if (reason) |r| func.call(js.Value, .{r}) else func.call(js.Value, .{})) catch {
            resolver.rejectError("ReadableStream.cancel", .{ .type_error = "Source cancel failed" });
            return resolver.promise();
        };
        // V8 adopts returned promises/thenables.
        resolver.resolve("ReadableStream.cancel", value);
    } else {
        resolver.resolve("ReadableStream.cancel", {});
    }
    return resolver.promise();
}

// JS orchestration is compiled in the current realm, and uses the native
// reader/writer implementations. No global prototype replacement is needed.
const PipeTransform = struct {
    writable: *WritableStream,
    readable: *ReadableStream,
};

const PipeOptions = struct {
    preventClose: bool = false,
    preventAbort: bool = false,
    preventCancel: bool = false,
    signal: ?js.Value = null,
};

pub fn pipeThrough(self: *ReadableStream, transform: PipeTransform, options: ?PipeOptions, exec: *const Execution) !*ReadableStream {
    if (self.getLocked() or transform.writable.getLocked()) return error.TypeError;
    const promise = try self.pipeTo(transform.writable, options, exec);
    const local = exec.context.local.?;
    const ignore = try local.compileFunction("return undefined;", &.{}, &.{});
    _ = try promise.thenAndCatch(ignore, ignore);
    return transform.readable;
}

pub fn pipeTo(self: *ReadableStream, destination: *WritableStream, options_: ?PipeOptions, exec: *const Execution) !js.Promise {
    const local = exec.context.local.?;
    if (self.getLocked() or destination.getLocked()) return local.rejectPromise(.{ .type_error = "Stream is locked" });
    const options = options_ orelse PipeOptions{};
    const reader = try self.getReader(exec);
    errdefer reader.releaseLock();
    const writer = try destination.getWriter(exec);
    errdefer writer.releaseLock();
    const run = try local.compileFunction(
        @embedFile("pipe.js"),
        &.{ "reader", "writer", "preventClose", "preventAbort", "preventCancel", "signal" },
        &.{},
    );
    return run.call(js.Promise, .{ reader, writer, options.preventClose, options.preventAbort, options.preventCancel, options.signal });
}

pub fn tee(self: *ReadableStream, exec: *const Execution) !js.Value {
    const streams = try self.teeStreams(exec);
    const local = exec.context.local.?;
    var result = local.newArray(2);
    _ = try result.set(0, streams[0], .{});
    _ = try result.set(1, streams[1], .{});
    return result.toValue();
}

pub fn teeStreams(self: *ReadableStream, exec: *const Execution) ![2]*ReadableStream {
    if (self.getLocked()) return error.TypeError;
    const local = exec.context.local.?;
    const reader = try self.getReader(exec);
    errdefer reader.releaseLock();
    const run = try local.compileFunction(@embedFile("tee.js"), &.{"reader"}, &.{});
    const result = try run.call(js.Value, .{reader});
    if (!result.isArray()) return error.TypeError;
    const streams = result.toArray();
    if (streams.len() != 2) return error.TypeError;
    return .{
        try local.jsValueToZig(*ReadableStream, try streams.get(0)),
        try local.jsValueToZig(*ReadableStream, try streams.get(1)),
    };
}

pub fn from(iterable: js.Value, exec: *const Execution) !js.Value {
    const local = exec.context.local.?;
    const run = try local.compileFunction(@embedFile("from.js"), &.{"iterable"}, &.{});
    return run.callRethrow(js.Value, .{iterable});
}

const Cancel = struct {
    callback: ?js.Function.Global = null,
    reason: ?[]const u8 = null,
    resolver: ?js.PromiseResolver.Global = null,
};

pub const JsApi = struct {
    pub const bridge = js.Bridge(ReadableStream);

    pub const Meta = struct {
        pub const name = "ReadableStream";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const constructor = bridge.constructor(ReadableStream.init, .{});
    pub const cancel = bridge.function(ReadableStream.cancelUnlocked, .{});
    pub const getReader = bridge.function(ReadableStream.getReader, .{});
    pub const pipeThrough = bridge.function(ReadableStream.pipeThrough, .{});
    pub const pipeTo = bridge.function(ReadableStream.pipeTo, .{});
    pub const locked = bridge.accessor(ReadableStream.getLocked, null, .{});
    pub const tee = bridge.function(ReadableStream.tee, .{});
    pub const from = bridge.function(ReadableStream.from, .{ .static = true });
    pub const values = bridge.function(ReadableStream.getAsyncIterator, .{});
    pub const symbol_async_iterator = bridge.iterator(ReadableStream.getAsyncIterator, .{ .async = true });
};

pub const AsyncIterator = struct {
    _stream: *ReadableStream,
    _reader: *ReadableStreamDefaultReader,

    pub fn init(stream: *ReadableStream, exec: *const Execution) !*AsyncIterator {
        const reader = try stream.getReader(exec);
        return exec._factory.create(AsyncIterator{
            ._reader = reader,
            ._stream = stream,
        });
    }

    pub fn next(self: *AsyncIterator, exec: *const Execution) !js.Promise {
        return self._reader.read(exec);
    }

    pub fn @"return"(self: *AsyncIterator, exec: *const Execution) !js.Promise {
        self._reader.releaseLock();
        return exec.context.local.?.resolvePromise(.{ .done = true, .value = null });
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(ReadableStream.AsyncIterator);

        pub const Meta = struct {
            pub const name = "ReadableStreamAsyncIterator";
            pub const skip_global = true;
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const next = bridge.function(ReadableStream.AsyncIterator.next, .{});
        pub const @"return" = bridge.function(ReadableStream.AsyncIterator.@"return", .{});
    };
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: ReadableStream" {
    try testing.htmlRunner("streams/readable_stream.html", .{});
}

test "WebApi: SPA network contracts" {
    try testing.htmlRunner("regression/spa_network_contracts.html", .{});
}

test "WebApi: SPA stream engine" {
    try testing.htmlRunner("regression/spa_stream_engine.html", .{});
}
