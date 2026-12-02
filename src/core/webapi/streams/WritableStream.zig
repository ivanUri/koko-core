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
        ._writer = null,
        ._controller = undefined,
        ._stored_error = null,
        ._write_fn = null,
        ._close_fn = null,
        ._transform_stream = null,
    });

    self._controller = try WritableStreamDefaultController.init(self, exec);

    if (sink_) |sink| {
        if (sink.start) |start| {
            try start.call(void, .{self._controller});
        }
        self._write_fn = sink.write;
        self._close_fn = sink.close;
        self._abort_fn = sink.abort;
    }

    return self;
}

pub fn initForTransform(transform_stream: *TransformStream, exec: *const Execution) !*WritableStream {
    const self = try exec._factory.create(WritableStream{
        ._state = .writable,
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
        return error.WriterLocked;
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

pub fn closeForWriter(self: *WritableStream, exec: *const Execution) !js.Promise {
    const local = exec.context.local.?;
    if (self._state != .writable) return local.rejectPromise(.{ .type_error = "Stream is not writable" });
    if (self._transform_stream != null) {
        self.closeStream(exec) catch return local.rejectPromise(.{ .type_error = "Stream close failed" });
        return local.resolvePromise(.{});
    }
    self._state = .closed;
    if (self._close_fn) |callback| {
        const value = local.toLocal(callback).call(js.Value, .{}) catch {
            self._state = .errored;
            return local.rejectPromise(.{ .type_error = "Sink close failed" });
        };
        return local.resolvePromise(value);
    }
    return local.resolvePromise(.{});
}

pub fn abortUnlocked(self: *WritableStream, reason: ?js.Value, exec: *const Execution) !js.Promise {
    if (self.getLocked()) return exec.context.local.?.rejectPromise(.{ .type_error = "WritableStream is locked" });
    return self.abortForWriter(reason, exec);
}

pub fn abortForWriter(self: *WritableStream, reason: ?js.Value, exec: *const Execution) !js.Promise {
    const local = exec.context.local.?;
    if (self._state != .writable) return local.resolvePromise(.{});
    self._state = .errored;
    self._stored_error = "Stream aborted";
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
