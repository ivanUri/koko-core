//! The two built-in queuing strategies of the Streams standard. Koko's streams
//! read `highWaterMark` only and count chunks, so the byte length reported by
//! `size` does not yet apply backpressure.
const std = @import("std");
const js = @import("../../../js/js.zig");
const Execution = js.Execution;

pub fn registerTypes() []const type {
    return &.{ ByteLengthQueuingStrategy, CountQueuingStrategy };
}

const Init = struct { highWaterMark: f64 };

pub const ByteLengthQueuingStrategy = struct {
    _high_water_mark: f64,

    pub fn init(options: Init, exec: *const Execution) !*ByteLengthQueuingStrategy {
        return exec._factory.create(ByteLengthQueuingStrategy{ ._high_water_mark = options.highWaterMark });
    }

    fn getHighWaterMark(self: *const ByteLengthQueuingStrategy) f64 {
        return self._high_water_mark;
    }

    // `chunk.byteLength`, whatever the chunk is.
    fn size(_: *const ByteLengthQueuingStrategy, chunk: js.Value) !js.Value {
        if (!chunk.isObject()) return error.TypeError;
        return chunk.toObject().get("byteLength");
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(ByteLengthQueuingStrategy);
        pub const Meta = struct {
            pub const name = "ByteLengthQueuingStrategy";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const constructor = bridge.constructor(ByteLengthQueuingStrategy.init, .{});
        pub const highWaterMark = bridge.accessor(ByteLengthQueuingStrategy.getHighWaterMark, null, .{});
        pub const size = bridge.function(ByteLengthQueuingStrategy.size, .{});
    };
};

pub const CountQueuingStrategy = struct {
    _high_water_mark: f64,

    pub fn init(options: Init, exec: *const Execution) !*CountQueuingStrategy {
        return exec._factory.create(CountQueuingStrategy{ ._high_water_mark = options.highWaterMark });
    }

    fn getHighWaterMark(self: *const CountQueuingStrategy) f64 {
        return self._high_water_mark;
    }

    fn size(_: *const CountQueuingStrategy) u32 {
        return 1;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(CountQueuingStrategy);
        pub const Meta = struct {
            pub const name = "CountQueuingStrategy";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const constructor = bridge.constructor(CountQueuingStrategy.init, .{});
        pub const highWaterMark = bridge.accessor(CountQueuingStrategy.getHighWaterMark, null, .{});
        pub const size = bridge.function(CountQueuingStrategy.size, .{});
    };
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: queuing strategies" {
    try testing.htmlRunner("regression/queuing_strategies.html", .{});
}
