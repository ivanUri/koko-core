//! RTCSessionDescription, RTCIceCandidate and RTCPeerConnectionIceEvent.

const std = @import("std");

const js = @import("../../../js/js.zig");
const Page = @import("../../../browser/Page.zig");
const Frame = @import("../../../browser/Frame.zig");
const Event = @import("../event/Event.zig");
const SdpParser = @import("../net/rtc/SdpParser.zig");
const String = @import("../../../../support/string.zig").String;

pub const SdpType = enum {
    offer,
    pranswer,
    answer,
    rollback,

    pub fn parse(value: []const u8) ?SdpType {
        return std.meta.stringToEnum(SdpType, value);
    }
};

pub const RTCSessionDescription = struct {
    _type: SdpType = .offer,
    _sdp: []const u8 = "",

    pub const Init = struct {
        type: ?[]const u8 = null,
        sdp: ?[]const u8 = null,
    };

    pub fn init(init_: ?Init, frame: *Frame) !*RTCSessionDescription {
        const options = init_ orelse return error.TypeError;
        const type_name = options.type orelse return error.TypeError;
        return frame._factory.create(RTCSessionDescription{
            ._type = SdpType.parse(type_name) orelse return error.TypeError,
            ._sdp = try frame.arena.dupe(u8, options.sdp orelse ""),
        });
    }

    pub fn getType(self: *const RTCSessionDescription) []const u8 {
        return @tagName(self._type);
    }

    pub fn getSdp(self: *const RTCSessionDescription) []const u8 {
        return self._sdp;
    }

    pub fn toJSON(self: *const RTCSessionDescription) struct { type: []const u8, sdp: []const u8 } {
        return .{ .type = @tagName(self._type), .sdp = self._sdp };
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(RTCSessionDescription);
        pub const Meta = struct {
            pub const name = "RTCSessionDescription";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const constructor = bridge.constructor(RTCSessionDescription.init, .{});
        pub const @"type" = bridge.accessor(RTCSessionDescription.getType, null, .{});
        pub const sdp = bridge.accessor(RTCSessionDescription.getSdp, null, .{});
        pub const toJSON = bridge.function(RTCSessionDescription.toJSON, .{});
    };
};

pub const RTCIceCandidate = struct {
    _candidate: []const u8 = "",
    _sdp_mid: ?[]const u8 = null,
    _sdp_mline_index: ?u16 = null,
    _username_fragment: ?[]const u8 = null,

    pub const Init = struct {
        candidate: ?[]const u8 = null,
        sdpMid: ?[]const u8 = null,
        sdpMLineIndex: ?u16 = null,
        usernameFragment: ?[]const u8 = null,
    };

    pub fn init(init_: ?Init, frame: *Frame) !*RTCIceCandidate {
        const options = init_ orelse Init{};
        if (options.sdpMid == null and options.sdpMLineIndex == null) return error.TypeError;
        return create(options, frame);
    }

    /// `options` strings are copied.
    pub fn create(options: Init, frame: *Frame) !*RTCIceCandidate {
        const arena = frame.arena;
        return frame._factory.create(RTCIceCandidate{
            ._candidate = try arena.dupe(u8, options.candidate orelse ""),
            ._sdp_mid = if (options.sdpMid) |v| try arena.dupe(u8, v) else null,
            ._sdp_mline_index = options.sdpMLineIndex,
            ._username_fragment = if (options.usernameFragment) |v| try arena.dupe(u8, v) else null,
        });
    }

    fn parsed(self: *const RTCIceCandidate) ?SdpParser.ParsedCandidate {
        var line = self._candidate;
        if (std.mem.startsWith(u8, line, "a=")) line = line[2..];
        if (!std.mem.startsWith(u8, line, "candidate:")) return null;
        return SdpParser.parseCandidate(line["candidate:".len..]);
    }

    pub fn getCandidate(self: *const RTCIceCandidate) []const u8 {
        return self._candidate;
    }
    pub fn getSdpMid(self: *const RTCIceCandidate) ?[]const u8 {
        return self._sdp_mid;
    }
    pub fn getSdpMLineIndex(self: *const RTCIceCandidate) ?u16 {
        return self._sdp_mline_index;
    }
    pub fn getUsernameFragment(self: *const RTCIceCandidate) ?[]const u8 {
        return self._username_fragment;
    }
    pub fn getFoundation(self: *const RTCIceCandidate) ?[]const u8 {
        return (self.parsed() orelse return null).foundation;
    }
    pub fn getComponent(self: *const RTCIceCandidate) ?[]const u8 {
        const value = (self.parsed() orelse return null).component;
        return if (value == 1) "rtp" else if (value == 2) "rtcp" else null;
    }
    pub fn getPriority(self: *const RTCIceCandidate) ?u32 {
        return (self.parsed() orelse return null).priority;
    }
    pub fn getAddress(self: *const RTCIceCandidate) ?[]const u8 {
        return (self.parsed() orelse return null).address;
    }
    pub fn getProtocol(self: *const RTCIceCandidate) ?[]const u8 {
        const value = (self.parsed() orelse return null).transport;
        return if (std.ascii.eqlIgnoreCase(value, "udp")) "udp" else if (std.ascii.eqlIgnoreCase(value, "tcp")) "tcp" else null;
    }
    pub fn getPort(self: *const RTCIceCandidate) ?u16 {
        return (self.parsed() orelse return null).port;
    }
    pub fn getTyp(self: *const RTCIceCandidate) ?[]const u8 {
        return (self.parsed() orelse return null).typ;
    }
    pub fn getTcpType(_: *const RTCIceCandidate) ?[]const u8 {
        return null;
    }
    pub fn getRelatedAddress(self: *const RTCIceCandidate) ?[]const u8 {
        return (self.parsed() orelse return null).related_address;
    }
    pub fn getRelatedPort(self: *const RTCIceCandidate) ?u16 {
        return (self.parsed() orelse return null).related_port;
    }

    pub fn toJSON(self: *const RTCIceCandidate) struct {
        candidate: []const u8,
        sdpMid: ?[]const u8,
        sdpMLineIndex: ?u16,
        usernameFragment: ?[]const u8,
    } {
        return .{
            .candidate = self._candidate,
            .sdpMid = self._sdp_mid,
            .sdpMLineIndex = self._sdp_mline_index,
            .usernameFragment = self._username_fragment,
        };
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(RTCIceCandidate);
        pub const Meta = struct {
            pub const name = "RTCIceCandidate";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const constructor = bridge.constructor(RTCIceCandidate.init, .{});
        pub const candidate = bridge.accessor(RTCIceCandidate.getCandidate, null, .{});
        pub const sdpMid = bridge.accessor(RTCIceCandidate.getSdpMid, null, .{});
        pub const sdpMLineIndex = bridge.accessor(RTCIceCandidate.getSdpMLineIndex, null, .{});
        pub const usernameFragment = bridge.accessor(RTCIceCandidate.getUsernameFragment, null, .{});
        pub const foundation = bridge.accessor(RTCIceCandidate.getFoundation, null, .{});
        pub const component = bridge.accessor(RTCIceCandidate.getComponent, null, .{});
        pub const priority = bridge.accessor(RTCIceCandidate.getPriority, null, .{});
        pub const address = bridge.accessor(RTCIceCandidate.getAddress, null, .{});
        pub const protocol = bridge.accessor(RTCIceCandidate.getProtocol, null, .{});
        pub const port = bridge.accessor(RTCIceCandidate.getPort, null, .{});
        pub const @"type" = bridge.accessor(RTCIceCandidate.getTyp, null, .{});
        pub const tcpType = bridge.accessor(RTCIceCandidate.getTcpType, null, .{});
        pub const relatedAddress = bridge.accessor(RTCIceCandidate.getRelatedAddress, null, .{});
        pub const relatedPort = bridge.accessor(RTCIceCandidate.getRelatedPort, null, .{});
        pub const toJSON = bridge.function(RTCIceCandidate.toJSON, .{});
    };
};

pub const RTCPeerConnectionIceEvent = struct {
    _proto: *Event,
    _candidate: ?*RTCIceCandidate = null,

    const IceEventOptions = struct {
        candidate: ?*RTCIceCandidate = null,
    };

    const Options = Event.inheritOptions(RTCPeerConnectionIceEvent, IceEventOptions);

    pub fn init(typ: []const u8, opts_: ?Options, page: *Page) !*RTCPeerConnectionIceEvent {
        const arena = try page.getArena(.tiny, "RTCPeerConnectionIceEvent");
        errdefer page.releaseArena(arena);
        return create(arena, try String.init(arena, typ, .{}), opts_, false, page);
    }

    pub fn initTrusted(typ: String, opts_: ?Options, page: *Page) !*RTCPeerConnectionIceEvent {
        const arena = try page.getArena(.tiny, "RTCPeerConnectionIceEvent.trusted");
        errdefer page.releaseArena(arena);
        return create(arena, typ, opts_, true, page);
    }

    fn create(arena: std.mem.Allocator, typ: String, opts_: ?Options, trusted: bool, page: *Page) !*RTCPeerConnectionIceEvent {
        const opts = opts_ orelse Options{};
        const event = try page.factory.event(arena, typ, RTCPeerConnectionIceEvent{
            ._proto = undefined,
            ._candidate = opts.candidate,
        });
        Event.populatePrototypes(event, opts, trusted);
        return event;
    }

    pub fn asEvent(self: *RTCPeerConnectionIceEvent) *Event {
        return self._proto;
    }

    pub fn getCandidate(self: *const RTCPeerConnectionIceEvent) ?*RTCIceCandidate {
        return self._candidate;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(RTCPeerConnectionIceEvent);
        pub const Meta = struct {
            pub const name = "RTCPeerConnectionIceEvent";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const constructor = bridge.constructor(RTCPeerConnectionIceEvent.init, .{ .length = 1 });
        pub const candidate = bridge.accessor(RTCPeerConnectionIceEvent.getCandidate, null, .{});
    };
};
