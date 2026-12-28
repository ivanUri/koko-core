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
const Frame = @import("../../../browser/Frame.zig");

const Element = @import("../dom/Element.zig");

const String = @import("../../../../support/string.zig").String;
const Allocator = std.mem.Allocator;

const DOMStringMap = @This();

_element: *Element,

fn getProperty(self: *DOMStringMap, name: String, frame: *Frame) !?String {
    const attr_name = try camelToKebab(frame.call_arena, name);
    return try self._element.getAttribute(attr_name, frame);
}

fn setProperty(self: *DOMStringMap, name: String, value: String, frame: *Frame) !void {
    const attr_name = try camelToKebab(frame.call_arena, name);
    return self._element.setAttributeSafe(attr_name, value, frame);
}

fn deleteProperty(self: *DOMStringMap, name: String, frame: *Frame) !void {
    const attr_name = try camelToKebab(frame.call_arena, name);
    try self._element.removeAttribute(attr_name, frame);
}

// fooBar -> data-foo-bar (with SSO optimization for short strings)
fn camelToKebab(arena: Allocator, camel: String) !String {
    const camel_str = camel.str();

    // The DOMStringMap setter/deleter conversion is intentionally not a
    // generic kebab-case conversion. WebIDL rejects a property name that has
    // a hyphen immediately followed by an ASCII lowercase letter; allowing it
    // would make the reverse data-* conversion ambiguous.
    for (camel_str, 0..) |c, index| {
        if (c == '-' and index + 1 < camel_str.len and std.ascii.isLower(camel_str[index + 1])) {
            return error.SyntaxError;
        }
    }

    // Calculate output length
    var output_len: usize = 5; // "data-"
    for (camel_str) |c| {
        output_len += 1;
        if (std.ascii.isUpper(c)) output_len += 1;
    }

    if (output_len <= 12) {
        // SSO path - no allocation!
        var content: [12]u8 = @splat(0);
        @memcpy(content[0..5], "data-");
        var idx: usize = 5;

        for (camel_str) |c| {
            if (std.ascii.isUpper(c)) {
                content[idx] = '-';
                idx += 1;
                content[idx] = std.ascii.toLower(c);
            } else {
                content[idx] = c;
            }
            idx += 1;
        }

        return .{ .len = @intCast(output_len), .payload = .{ .content = @bitCast(content) } };
    }

    // Fallback: allocate for longer strings
    var result: std.ArrayList(u8) = .empty;
    try result.ensureTotalCapacity(arena, output_len);
    result.appendSliceAssumeCapacity("data-");

    for (camel_str) |c| {
        if (std.ascii.isUpper(c)) {
            result.appendAssumeCapacity('-');
            result.appendAssumeCapacity(std.ascii.toLower(c));
        } else {
            result.appendAssumeCapacity(c);
        }
    }

    return try String.init(arena, result.items, .{});
}

// data-foo-bar -> fooBar
fn kebabToCamel(arena: Allocator, kebab: []const u8) !?[]const u8 {
    if (!std.mem.startsWith(u8, kebab, "data-")) {
        return null;
    }

    const data_part = kebab[5..]; // Skip "data-"
    if (data_part.len == 0) {
        return null;
    }

    var result: std.ArrayList(u8) = .empty;
    try result.ensureTotalCapacity(arena, data_part.len);

    var index: usize = 0;
    while (index < data_part.len) : (index += 1) {
        const c = data_part[index];
        if (c == '-' and index + 1 < data_part.len and std.ascii.isLower(data_part[index + 1])) {
            result.appendAssumeCapacity(std.ascii.toUpper(data_part[index + 1]));
            index += 1;
        } else {
            result.appendAssumeCapacity(c);
        }
    }

    return result.items;
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(DOMStringMap);

    pub const Meta = struct {
        pub const name = "DOMStringMap";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const @"[]" = bridge.namedIndexed(getProperty, setProperty, deleteProperty, null, .{
        .null_as_undefined = true,
        .dom_exception = true,
    });
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: DOMStringMap named property conversion" {
    try testing.htmlRunner("regression/dom_string_map_named_properties.html", .{});
}
