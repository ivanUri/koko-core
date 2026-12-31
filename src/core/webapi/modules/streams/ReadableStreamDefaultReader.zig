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
const ReadableStreamDefaultController = @import("ReadableStreamDefaultController.zig");

const Execution = js.Execution;

const ReadableStreamDefaultReader = @This();

_stream: ?*ReadableStream,
_execution: *const Execution,

pub fn construct(stream: *ReadableStream, exec: *const Execution) !*ReadableStreamDefaultReader {
    if (stream.getLocked()) return error.TypeError;
    return stream.getReader(exec);
}

pub fn init(stream: *ReadableStream, exec: *const Execution) !*ReadableStreamDefaultReader {
    return exec._factory.create(ReadableStreamDefaultReader{
        ._stream = stream,
        ._execution = exec,
    });
}

pub const ReadResult = struct {
    done: bool,
    value: Chunk,

    // Done like this so that we can properly return undefined in some cases
    const Chunk = union(enum) {
        empty,
        string: []const u8,
        uint8array: js.TypedArray(u8),
        js_value: js.Value.Global,

        pub fn fromChunk(chunk: ReadableStreamDefaultController.Chunk) Chunk {
            return switch (chunk) {
                .string => |s| .{ .string = s },
                .uint8array => |arr| .{ .uint8array = arr },
                .js_value => |val| .{ .js_value = val },
                .pooled => |bytes| .{ .uint8array = .{ .values = bytes } },
            };
        }
    };
};

pub fn read(self: *ReadableStreamDefaultReader, exec: *const Execution) !js.Promise {
    const local = exec.context.local.?;
    const stream = self._stream orelse {
        return local.rejectPromise(.{ .type_error = "Reader has been released" });
    };

    if (stream._state == .errored) {
        return stream.rejectedPromise(local);
    }

    if (stream._controller.dequeue()) |chunk| {
        // resolvePromise copies the bytes into the result value.
        defer stream._controller.releaseChunk(chunk);
        const result = ReadResult{
            .done = false,
            .value = .fromChunk(chunk),
        };
        return local.resolvePromise(result);
    }

    if (stream._state == .closed) {
        const result = ReadResult{
            .done = true,
            .value = .empty,
        };
        return local.resolvePromise(result);
    }

    // No data, but not closed. We need to queue the read for any future data
    const pending = try stream._controller.addPendingRead();
    stream.callPullIfNeeded() catch {
        try stream._controller.doError("Source pull failed");
    };
    return pending;
}

pub fn getClosed(self: *ReadableStreamDefaultReader, exec: *const Execution) !js.Promise {
    const stream = self._stream orelse {
        return exec.context.local.?.rejectPromise(.{ .type_error = "Reader has been released" });
    };
    return stream.getClosedPromise(exec);
}

pub fn releaseLock(self: *ReadableStreamDefaultReader) void {
    if (self._stream) |stream| {
        const local = self._execution.context.local orelse {
            stream.releaseReader();
            self._stream = null;
            return;
        };
        // Detach before settling promises so a subsequent reader cannot
        // inherit pending requests owned by the released reader.
        stream.releaseReader();
        self._stream = null;
        for (stream._controller._pending_reads.items) |resolver| {
            local.toLocal(resolver).rejectError("reader released", .{ .type_error = "Reader has been released" });
        }
        stream._controller._pending_reads.clearRetainingCapacity();
        if (stream._closed_resolver) |resolver| {
            stream._closed_resolver = null;
            local.toLocal(resolver).rejectError("reader released", .{ .type_error = "Reader has been released" });
        }
        self._stream = null;
    }
}

pub fn cancel(self: *ReadableStreamDefaultReader, reason_: ?js.Value, exec: *const Execution) !js.Promise {
    const stream = self._stream orelse {
        return exec.context.local.?.rejectPromise(.{ .type_error = "Reader has been released" });
    };

    // Cancelling a reader does not release its lock. The stream remains
    // locked until releaseLock() is explicitly called.
    return stream.cancel(reason_, exec);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(ReadableStreamDefaultReader);

    pub const Meta = struct {
        pub const name = "ReadableStreamDefaultReader";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const constructor = bridge.constructor(ReadableStreamDefaultReader.construct, .{});
    pub const read = bridge.function(ReadableStreamDefaultReader.read, .{});
    pub const cancel = bridge.function(ReadableStreamDefaultReader.cancel, .{});
    pub const releaseLock = bridge.function(ReadableStreamDefaultReader.releaseLock, .{});
    pub const closed = bridge.accessor(ReadableStreamDefaultReader.getClosed, null, .{});
};
