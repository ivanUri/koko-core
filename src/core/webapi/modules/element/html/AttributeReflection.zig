// Shared HTML content-attribute reflection. These helpers do not implement
// network loading, permission policy, or element-specific algorithms.
const std = @import("std");
const Frame = @import("../../../../browser/Frame.zig");

// Do not force comptime String.wrap for attribute names: names longer than
// the 12-byte inline representation require a runtime pointer to the literal.

pub fn String(comptime T: type, comptime name: []const u8) type {
    return struct {
        pub fn get(self: *T) []const u8 {
            return self.asElement().getAttributeSafe(.wrap(name)) orelse "";
        }
        pub fn set(self: *T, value: []const u8, frame: *Frame) !void {
            try self.asElement().setAttributeSafe(.wrap(name), .wrap(value), frame);
        }
    };
}

pub fn Boolean(comptime T: type, comptime name: []const u8) type {
    return struct {
        pub fn get(self: *T) bool {
            return self.asElement().hasAttributeSafe(.wrap(name));
        }
        pub fn set(self: *T, value: bool, frame: *Frame) !void {
            if (value) {
                try self.asElement().setAttributeSafe(.wrap(name), .wrap(""), frame);
            } else {
                try self.asElement().removeAttribute(.wrap(name), frame);
            }
        }
    };
}

pub fn Enumerated(comptime T: type, comptime name: []const u8, comptime values: []const []const u8, comptime fallback: []const u8) type {
    return struct {
        pub fn get(self: *T) []const u8 {
            const value = self.asElement().getAttributeSafe(.wrap(name)) orelse return fallback;
            for (values) |keyword| {
                if (std.ascii.eqlIgnoreCase(value, keyword)) return keyword;
            }
            return fallback;
        }
        pub const set = String(T, name).set;
    };
}

// HTML reflected unsigned long limited to positive values.
pub fn PositiveInteger(comptime T: type, comptime name: []const u8, comptime fallback: u32) type {
    return struct {
        pub fn get(self: *T) u32 {
            const raw = self.asElement().getAttributeSafe(.wrap(name)) orelse return fallback;
            var value = std.mem.trimStart(u8, raw, " \t\n\r\x0c");
            if (value.len > 0 and value[0] == '+') value = value[1..];
            var end: usize = 0;
            while (end < value.len and std.ascii.isDigit(value[end])) : (end += 1) {}
            if (end == 0) return fallback;
            const parsed = std.fmt.parseInt(u32, value[0..end], 10) catch return fallback;
            return if (parsed == 0 or parsed > std.math.maxInt(i32)) fallback else parsed;
        }
        pub fn set(self: *T, value: u32, frame: *Frame) !void {
            if (value == 0) return error.IndexSizeError;
            var buffer: [32]u8 = undefined;
            const text = try std.fmt.bufPrint(&buffer, "{d}", .{if (value > std.math.maxInt(i32)) fallback else value});
            try self.asElement().setAttributeSafe(.wrap(name), .wrap(text), frame);
        }
    };
}

// URL reflection for submit controls: an absent or empty formaction uses
// the owning document URL, not the associated form's action attribute.
pub fn FormAction(comptime T: type) type {
    return struct {
        pub fn get(self: *T, frame: *Frame) ![]const u8 {
            const element = self.asElement();
            const owner = element.asNode().ownerFrame(frame);
            const value = element.getAttributeSafe(.wrap("formaction")) orelse return owner.url;
            if (value.len == 0) return owner.url;
            return element.asNode().resolveURL(value, owner, .{});
        }
        pub const set = String(T, "formaction").set;
    };
}

// The known-values reflection differs from submission defaults: absent or
// unknown keywords return the empty string for submit button overrides.
pub fn FormMethod(comptime T: type) type {
    return Enumerated(T, "formmethod", &.{ "get", "post", "dialog" }, "");
}

pub fn FormEnctype(comptime T: type) type {
    return Enumerated(T, "formenctype", &.{ "application/x-www-form-urlencoded", "multipart/form-data", "text/plain" }, "");
}

pub fn ReferrerPolicy(comptime T: type) type {
    return Enumerated(T, "referrerpolicy", &.{ "", "no-referrer", "no-referrer-when-downgrade", "same-origin", "origin", "strict-origin", "origin-when-cross-origin", "strict-origin-when-cross-origin", "unsafe-url" }, "");
}

// [LegacyNullToEmptyString] content-attribute reflection differs from ordinary
// DOMString reflection: assigning null sets an empty attribute, not "null".
pub fn LegacyNullString(comptime T: type, comptime name: []const u8) type {
    return struct {
        pub const get = String(T, name).get;
        pub fn set(self: *T, value: @import("../../../../js/js.zig").Value, frame: *Frame) !void {
            if (value.isNull()) return String(T, name).set(self, "", frame);
            return String(T, name).set(self, try value.toZig([]const u8), frame);
        }
    };
}

// Ordinary reflected unsigned long, including zero. The HTML reflection
// range is 0..2147483647, independent of the WebIDL unsigned-long conversion.
pub fn NonNegativeInteger(comptime T: type, comptime name: []const u8) type {
    return struct {
        pub fn get(self: *T) u32 {
            const raw = self.asElement().getAttributeSafe(.wrap(name)) orelse return 0;
            var value = std.mem.trimStart(u8, raw, " \t\n\r\x0c");
            if (value.len > 0 and value[0] == '+') value = value[1..];
            var end: usize = 0;
            while (end < value.len and std.ascii.isDigit(value[end])) : (end += 1) {}
            if (end == 0) return 0;
            const parsed = std.fmt.parseInt(u32, value[0..end], 10) catch return 0;
            return if (parsed > std.math.maxInt(i32)) 0 else parsed;
        }
        pub fn set(self: *T, value: u32, frame: *Frame) !void {
            var buffer: [32]u8 = undefined;
            const text = try std.fmt.bufPrint(&buffer, "{d}", .{if (value > std.math.maxInt(i32)) 0 else value});
            try self.asElement().setAttributeSafe(.wrap(name), .wrap(text), frame);
        }
    };
}

// Nullable enumerated CORS-settings attribute. Preserve the content attribute
// verbatim; the IDL getter exposes its normalized state.
pub fn CrossOrigin(comptime T: type) type {
    return struct {
        pub fn get(self: *T) ?[]const u8 {
            const value = self.asElement().getAttributeSafe(.wrap("crossorigin")) orelse return null;
            return if (std.ascii.eqlIgnoreCase(value, "use-credentials")) "use-credentials" else "anonymous";
        }

        pub fn set(self: *T, value: @import("../../../../js/js.zig").Value, frame: *Frame) !void {
            if (value.isNull() or value.isUndefined()) {
                try self.asElement().removeAttribute(.wrap("crossorigin"), frame);
                return;
            }
            try String(T, "crossorigin").set(self, try value.toZig([]const u8), frame);
        }
    };
}

pub fn Blocking(comptime T: type) type {
    return struct {
        pub fn get(self: *T, frame: *Frame) !*@import("../../collections/collections.zig").DOMTokenList {
            return self.asElement().getBlockingList(frame);
        }

        pub fn set(self: *T, value: @import("../../../../../support/string.zig").String, frame: *Frame) !void {
            const list = try get(self, frame);
            try list.setValue(value, frame);
        }
    };
}

// URL-valued HTML content attributes retain their raw content on assignment.
// Resolution is against the owning document, not the calling Window.
pub fn Url(comptime T: type, comptime name: []const u8) type {
    return struct {
        pub fn get(self: *T, frame: *Frame) ![]const u8 {
            const element = self.asElement();
            const value = element.getAttributeSafe(.wrap(name)) orelse return "";
            const owner = element.asNode().ownerFrame(frame);
            return element.asNode().resolveURL(value, owner, .{}) catch |err| switch (err) {
                error.OutOfMemory => return err,
                else => value,
            };
        }

        pub const set = String(T, name).set;
    };
}

// HTML dimension attributes use the rendered size when applicable and an
// ordinary nonnegative content-attribute fallback otherwise.
pub fn InputDimension(comptime T: type, comptime name: []const u8) type {
    return struct {
        pub fn get(self: *T, frame: *Frame) u32 {
            const element = self.asElement();
            if (std.mem.eql(u8, self.getType(), "image") and element.asNode().isConnected()) {
                const owner = element.asNode().ownerFrame(frame);
                const rects = element.getClientRects(owner) catch return NonNegativeInteger(T, name).get(self);
                if (rects.len != 0) {
                    const rect = rects[0];
                    const size = if (comptime std.mem.eql(u8, name, "width")) rect._width else rect._height;
                    if (std.math.isFinite(size)) return @intFromFloat(@min(@max(0, @round(size)), @as(f64, @floatFromInt(std.math.maxInt(u32)))));
                }
            }
            return NonNegativeInteger(T, name).get(self);
        }

        pub const set = NonNegativeInteger(T, name).set;
    };
}

// Reflected long: any 32-bit signed integer, zero when absent or invalid.
pub fn Long(comptime T: type, comptime name: []const u8) type {
    return struct {
        pub fn get(self: *T) i32 {
            const raw = self.asElement().getAttributeSafe(.wrap(name)) orelse return 0;
            const value = std.mem.trimStart(u8, raw, " \t\n\r\x0c");
            var end: usize = if (value.len > 0 and (value[0] == '-' or value[0] == '+')) 1 else 0;
            while (end < value.len and std.ascii.isDigit(value[end])) : (end += 1) {}
            return std.fmt.parseInt(i32, value[0..end], 10) catch 0;
        }
        pub fn set(self: *T, value: i32, frame: *Frame) !void {
            var buffer: [16]u8 = undefined;
            const text = try std.fmt.bufPrint(&buffer, "{d}", .{value});
            try self.asElement().setAttributeSafe(.wrap(name), .wrap(text), frame);
        }
    };
}
