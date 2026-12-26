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

const js = @import("../../../js/js.zig");
const WritableStream = @import("WritableStream.zig");

const Execution = js.Execution;

const WritableStreamDefaultController = @This();

_stream: *WritableStream,

pub fn init(stream: *WritableStream, exec: *const Execution) !*WritableStreamDefaultController {
    return exec._factory.create(WritableStreamDefaultController{
        ._stream = stream,
    });
}

pub fn doError(self: *WritableStreamDefaultController, reason: js.Value) void {
    if (self._stream._state != .writable) return;
    self._stream._stored_error_value = reason.persist() catch null;
    self._stream.failNative("Sink controller error");
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(WritableStreamDefaultController);

    pub const Meta = struct {
        pub const name = "WritableStreamDefaultController";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const @"error" = bridge.function(errorArgument, .{});
    fn errorArgument(self: *WritableStreamDefaultController, value: ?js.Value, exec: *js.Execution) !void {
        const local = exec.context.local.?;
        return self.doError(value orelse js.Value{ .local = local, .handle = local.isolate.initUndefined() });
    }
};
