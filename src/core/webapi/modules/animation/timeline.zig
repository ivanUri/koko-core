//! AnimationTimeline and DocumentTimeline.

const std = @import("std");
const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");

pub fn registerTypes() []const type {
    return &.{ AnimationTimeline, DocumentTimeline };
}

pub const AnimationTimeline = struct {
    _type: Type,
    _frame: *Frame,

    pub const Type = union(enum) {
        document: *DocumentTimeline,
    };

    pub fn now(self: *const AnimationTimeline) f64 {
        return switch (self._type) {
            .document => |d| self._frame.window._performance.now() - d._origin_time,
        };
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(AnimationTimeline);
        pub const Meta = struct {
            pub const name = "AnimationTimeline";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const currentTime = bridge.accessor(AnimationTimeline.now, null, .{});
    };
};

pub const DocumentTimeline = struct {
    _proto: *AnimationTimeline,
    _origin_time: f64,

    const Options = struct {
        originTime: f64 = 0,
    };

    pub fn init(options: ?Options, frame: *Frame) !*DocumentTimeline {
        const origin = if (options) |o| o.originTime else 0;
        if (!std.math.isFinite(origin)) return error.TypeError;
        const self = try frame._factory.create(DocumentTimeline{ ._proto = undefined, ._origin_time = origin });
        self._proto = try frame._factory.create(AnimationTimeline{ ._type = .{ .document = self }, ._frame = frame });
        return self;
    }

    /// `document.timeline`, one per document.
    pub fn of(frame: *Frame) !*DocumentTimeline {
        if (frame._document_timeline) |timeline| return timeline;
        const timeline = try init(null, frame);
        frame._document_timeline = timeline;
        return timeline;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(DocumentTimeline);
        pub const Meta = struct {
            pub const name = "DocumentTimeline";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const constructor = bridge.constructor(DocumentTimeline.init, .{});
    };
};
