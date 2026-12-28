//! RTCSctpTransport, RTCDtlsTransport and RTCIceTransport. They are views of
//! one peer connection's transport state; the connection updates them.

const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const Event = @import("../event/Event.zig");
const EventTarget = @import("../event/EventTarget.zig");
const String = @import("../../../../support/string.zig").String;

pub fn fire(target: *EventTarget, frame: *Frame, name: []const u8, handler: ?js.Function.Global) !void {
    const event = try Event.initTrusted(String.wrap(name), .{}, frame._page);
    try frame._event_manager.dispatchDirect(target, event, handler, .{ .context = "RTC event" });
}

pub const RTCIceTransport = struct {
    _proto: *EventTarget,
    _controlled: bool = false,
    _state: []const u8 = "new",
    _gathering_state: []const u8 = "new",
    _on_state_change: ?js.Function.Global = null,
    _on_gathering_state_change: ?js.Function.Global = null,
    _on_selected_candidate_pair_change: ?js.Function.Global = null,

    pub fn getRole(self: *const RTCIceTransport) []const u8 {
        return if (self._controlled) "controlled" else "controlling";
    }
    pub fn getComponent(_: *const RTCIceTransport) []const u8 {
        return "rtp";
    }
    pub fn getState(self: *const RTCIceTransport) []const u8 {
        return self._state;
    }
    pub fn getGatheringState(self: *const RTCIceTransport) []const u8 {
        return self._gathering_state;
    }
    pub fn getOnStateChange(self: *const RTCIceTransport) ?js.Function.Global {
        return self._on_state_change;
    }
    pub fn setOnStateChange(self: *RTCIceTransport, cb: ?js.Function.Global) void {
        self._on_state_change = cb;
    }
    pub fn getOnGatheringStateChange(self: *const RTCIceTransport) ?js.Function.Global {
        return self._on_gathering_state_change;
    }
    pub fn setOnGatheringStateChange(self: *RTCIceTransport, cb: ?js.Function.Global) void {
        self._on_gathering_state_change = cb;
    }
    pub fn getOnSelectedCandidatePairChange(self: *const RTCIceTransport) ?js.Function.Global {
        return self._on_selected_candidate_pair_change;
    }
    pub fn setOnSelectedCandidatePairChange(self: *RTCIceTransport, cb: ?js.Function.Global) void {
        self._on_selected_candidate_pair_change = cb;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(RTCIceTransport);
        pub const Meta = struct {
            pub const name = "RTCIceTransport";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const role = bridge.accessor(RTCIceTransport.getRole, null, .{});
        pub const component = bridge.accessor(RTCIceTransport.getComponent, null, .{});
        pub const state = bridge.accessor(RTCIceTransport.getState, null, .{});
        pub const gatheringState = bridge.accessor(RTCIceTransport.getGatheringState, null, .{});
        pub const onstatechange = bridge.accessor(RTCIceTransport.getOnStateChange, RTCIceTransport.setOnStateChange, .{});
        pub const ongatheringstatechange = bridge.accessor(RTCIceTransport.getOnGatheringStateChange, RTCIceTransport.setOnGatheringStateChange, .{});
        pub const onselectedcandidatepairchange = bridge.accessor(RTCIceTransport.getOnSelectedCandidatePairChange, RTCIceTransport.setOnSelectedCandidatePairChange, .{});
    };
};

pub const RTCDtlsTransport = struct {
    _proto: *EventTarget,
    _ice: *RTCIceTransport,
    _state: []const u8 = "new",
    _on_state_change: ?js.Function.Global = null,
    _on_error: ?js.Function.Global = null,

    pub fn getIceTransport(self: *const RTCDtlsTransport) *RTCIceTransport {
        return self._ice;
    }
    pub fn getState(self: *const RTCDtlsTransport) []const u8 {
        return self._state;
    }
    pub fn getOnStateChange(self: *const RTCDtlsTransport) ?js.Function.Global {
        return self._on_state_change;
    }
    pub fn setOnStateChange(self: *RTCDtlsTransport, cb: ?js.Function.Global) void {
        self._on_state_change = cb;
    }
    pub fn getOnError(self: *const RTCDtlsTransport) ?js.Function.Global {
        return self._on_error;
    }
    pub fn setOnError(self: *RTCDtlsTransport, cb: ?js.Function.Global) void {
        self._on_error = cb;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(RTCDtlsTransport);
        pub const Meta = struct {
            pub const name = "RTCDtlsTransport";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const iceTransport = bridge.accessor(RTCDtlsTransport.getIceTransport, null, .{});
        pub const state = bridge.accessor(RTCDtlsTransport.getState, null, .{});
        pub const onstatechange = bridge.accessor(RTCDtlsTransport.getOnStateChange, RTCDtlsTransport.setOnStateChange, .{});
        pub const onerror = bridge.accessor(RTCDtlsTransport.getOnError, RTCDtlsTransport.setOnError, .{});
    };
};

pub const RTCSctpTransport = struct {
    _proto: *EventTarget,
    _dtls: *RTCDtlsTransport,
    _state: []const u8 = "connecting",
    _max_message_size: u32 = 262144,
    _on_state_change: ?js.Function.Global = null,

    pub fn getTransport(self: *const RTCSctpTransport) *RTCDtlsTransport {
        return self._dtls;
    }
    pub fn getState(self: *const RTCSctpTransport) []const u8 {
        return self._state;
    }
    pub fn getMaxMessageSize(self: *const RTCSctpTransport) u32 {
        return self._max_message_size;
    }
    pub fn getMaxChannels(_: *const RTCSctpTransport) u32 {
        return 65535;
    }
    pub fn getOnStateChange(self: *const RTCSctpTransport) ?js.Function.Global {
        return self._on_state_change;
    }
    pub fn setOnStateChange(self: *RTCSctpTransport, cb: ?js.Function.Global) void {
        self._on_state_change = cb;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(RTCSctpTransport);
        pub const Meta = struct {
            pub const name = "RTCSctpTransport";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const transport = bridge.accessor(RTCSctpTransport.getTransport, null, .{});
        pub const state = bridge.accessor(RTCSctpTransport.getState, null, .{});
        pub const maxMessageSize = bridge.accessor(RTCSctpTransport.getMaxMessageSize, null, .{});
        pub const maxChannels = bridge.accessor(RTCSctpTransport.getMaxChannels, null, .{});
        pub const onstatechange = bridge.accessor(RTCSctpTransport.getOnStateChange, RTCSctpTransport.setOnStateChange, .{});
    };
};
