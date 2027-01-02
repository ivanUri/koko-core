//! Permissions Policy as observed through `HTMLIFrameElement.permissionsPolicy`:
//! the `allow` and `allowfullscreen` container policy, each feature's default
//! allowlist, and inheritance through ancestor frames. The `Permissions-Policy`
//! response header is not processed, so a top-level document allows every
//! feature. Nothing here enforces the policy on the features themselves.

const std = @import("std");
const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const URL = @import("../../../browser/URL.zig");
const IFrameSandbox = @import("../../../browser/IFrameSandbox.zig");
const IFrame = @import("../element/html/IFrame.zig");

const PermissionsPolicy = @This();

_iframe: *IFrame,

const Default = enum { self, all };

/// In alphabetical order, which features() and allowedFeatures() preserve.
const feature_table = .{
    .{ "accelerometer", .self },
    .{ "autoplay", .self },
    .{ "camera", .self },
    .{ "clipboard-read", .self },
    .{ "clipboard-write", .self },
    .{ "display-capture", .self },
    .{ "encrypted-media", .self },
    .{ "fullscreen", .self },
    .{ "geolocation", .self },
    .{ "gyroscope", .self },
    .{ "hid", .self },
    .{ "magnetometer", .self },
    .{ "microphone", .self },
    .{ "midi", .self },
    .{ "payment", .self },
    .{ "picture-in-picture", .all },
    .{ "publickey-credentials-get", .self },
    .{ "screen-wake-lock", .self },
    .{ "serial", .self },
    .{ "sync-xhr", .all },
    .{ "usb", .self },
    .{ "web-share", .self },
    .{ "xr-spatial-tracking", .self },
};

const features_by_name = std.StaticStringMap(Default).initComptime(feature_table);

const feature_names = blk: {
    var list: [feature_table.len][]const u8 = undefined;
    for (0..feature_table.len) |i| list[i] = feature_table[i][0];
    const final = list;
    break :blk final;
};

/// The allowlist `allow` states for `feature`, or null if it does not mention
/// it. The first declaration wins.
fn declared(iframe: *IFrame, feature: []const u8) ?[]const u8 {
    const raw = iframe.asElement().getAttributeSafe(comptime .wrap("allow")) orelse return null;
    var directives = std.mem.splitScalar(u8, raw, ';');
    while (directives.next()) |directive| {
        const trimmed = std.mem.trim(u8, directive, &std.ascii.whitespace);
        const end = std.mem.indexOfAny(u8, trimmed, &std.ascii.whitespace) orelse trimmed.len;
        if (std.mem.eql(u8, trimmed[0..end], feature)) {
            return std.mem.trim(u8, trimmed[end..], &std.ascii.whitespace);
        }
    }
    return null;
}

fn sameOrigin(a: ?[]const u8, b: ?[]const u8) bool {
    return a != null and b != null and std.mem.eql(u8, a.?, b.?);
}

fn originOf(arena: std.mem.Allocator, url: []const u8) !?[]const u8 {
    return URL.getOrigin(arena, try std.fmt.allocPrintSentinel(arena, "{s}", .{url}, 0));
}

/// The origin the iframe's attributes navigate to; null when opaque.
fn declaredOrigin(iframe: *IFrame, parent: *Frame) !?[]const u8 {
    if (IFrameSandbox.usesOpaqueOrigin(IFrameSandbox.parse(iframe))) return null;
    const element = iframe.asElement();
    if (element.getAttributeSafe(comptime .wrap("srcdoc")) != null) return parent.origin;
    const src = element.getAttributeSafe(comptime .wrap("src")) orelse "";
    if (src.len == 0 or std.mem.startsWith(u8, src, "about:")) return parent.origin;
    const resolved = URL.resolve(parent.call_arena, parent.base(), src, .{ .encoding = parent.charset }) catch return parent.origin;
    return URL.getOrigin(parent.call_arena, resolved);
}

/// Whether the document in `iframe`, a child of `parent`, may use `feature`
/// from `origin`.
fn containerAllows(iframe: *IFrame, parent: *Frame, feature: []const u8, origin: ?[]const u8) !bool {
    const default = features_by_name.get(feature) orelse return false;
    if (!try documentAllows(parent, feature)) return false;

    const allowlist = declared(iframe, feature) orelse {
        if (std.mem.eql(u8, feature, "fullscreen") and
            iframe.asElement().getAttributeSafe(.wrap("allowfullscreen")) != null) return true;
        return default == .all or sameOrigin(origin, parent.origin);
    };

    // A feature named without an allowlist means 'src'.
    var tokens = std.mem.tokenizeAny(u8, if (allowlist.len == 0) "'src'" else allowlist, &std.ascii.whitespace);
    while (tokens.next()) |token| {
        if (std.mem.eql(u8, token, "*")) return true;
        if (std.ascii.eqlIgnoreCase(token, "'none'")) continue;
        if (std.ascii.eqlIgnoreCase(token, "'self'")) {
            if (sameOrigin(origin, parent.origin)) return true;
        } else if (std.ascii.eqlIgnoreCase(token, "'src'")) {
            const source = try declaredOrigin(iframe, parent);
            // Opaque origins have no serialization to compare.
            if (source == null and origin == null) return true;
            if (sameOrigin(origin, source)) return true;
        } else {
            const listed = originOf(parent.call_arena, token) catch continue;
            if (sameOrigin(origin, listed)) return true;
        }
    }
    return false;
}

/// Whether the document in `frame` may use `feature` itself.
fn documentAllows(frame: *Frame, feature: []const u8) anyerror!bool {
    const parent = frame.parent orelse return true;
    const iframe = frame.iframe orelse return true;
    return containerAllows(iframe, parent, feature, frame.origin);
}

fn parentFrame(self: *const PermissionsPolicy, frame: *Frame) *Frame {
    return self._iframe.asNode().ownerFrame(frame);
}

pub fn allowsFeature(self: *const PermissionsPolicy, feature: []const u8, origin: ?[]const u8, frame: *Frame) !bool {
    const parent = self.parentFrame(frame);
    const target = if (origin) |value|
        originOf(parent.call_arena, value) catch return false
    else
        try declaredOrigin(self._iframe, parent);
    return containerAllows(self._iframe, parent, feature, target);
}

pub fn features(_: *const PermissionsPolicy) []const []const u8 {
    return &feature_names;
}

pub fn allowedFeatures(self: *const PermissionsPolicy, frame: *Frame) ![]const []const u8 {
    var allowed: std.ArrayList([]const u8) = .empty;
    for (feature_names) |feature| {
        if (try self.allowsFeature(feature, null, frame)) {
            try allowed.append(frame.call_arena, feature);
        }
    }
    return allowed.items;
}

pub fn getAllowlistForFeature(self: *const PermissionsPolicy, feature: []const u8, frame: *Frame) ![]const []const u8 {
    if (!try self.allowsFeature(feature, null, frame)) return &.{};

    const everyone = if (declared(self._iframe, feature)) |allowlist| blk: {
        var tokens = std.mem.tokenizeAny(u8, allowlist, &std.ascii.whitespace);
        while (tokens.next()) |token| {
            if (std.mem.eql(u8, token, "*")) break :blk true;
        }
        break :blk false;
    } else features_by_name.get(feature).? == .all;

    const parent = self.parentFrame(frame);
    const result = try frame.call_arena.alloc([]const u8, 1);
    result[0] = if (everyone) "*" else try declaredOrigin(self._iframe, parent) orelse "null";
    return result;
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(PermissionsPolicy);

    pub const Meta = struct {
        pub const name = "PermissionsPolicy";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const allowsFeature = bridge.function(PermissionsPolicy.allowsFeature, .{});
    pub const features = bridge.function(PermissionsPolicy.features, .{});
    pub const allowedFeatures = bridge.function(PermissionsPolicy.allowedFeatures, .{});
    pub const getAllowlistForFeature = bridge.function(PermissionsPolicy.getAllowlistForFeature, .{});
};
