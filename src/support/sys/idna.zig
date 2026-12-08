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

const std = @import("std");

const Backend = @import("../../core/browser/URLBackend.zig");
const Allocator = std.mem.Allocator;
pub const Error = error{Idna} || Allocator.Error;

pub fn needsAscii(host: []const u8) bool {
    for (host) |byte| if (byte >= 0x80) return true;
    return false;
}

pub fn toAscii(allocator: Allocator, host: []const u8) Error![]u8 {
    if (!needsAscii(host)) return allocator.dupe(u8, host);
    return (Backend.textResult(allocator, .host, host) catch |err| switch (err) {
        error.OutOfMemory => return error.OutOfMemory,
        else => return error.Idna,
    }) orelse error.Idna;
}

const testing = @import("../../testing/testing.zig");

test "idna: ASCII passthrough" {
    try testing.expectEqual(false, needsAscii("example.com"));
    const out = try toAscii(testing.allocator, "example.com");
    defer testing.allocator.free(out);
    try testing.expectString("example.com", out);
}

test "idna: non-ASCII to punycode" {
    try testing.expectEqual(true, needsAscii("räksmörgås.se"));
    const out = try toAscii(testing.allocator, "räksmörgås.se");
    defer testing.allocator.free(out);
    try testing.expectString("xn--rksmrgs-5wao1o.se", out);
}

test "idna: German sharp s with non-transitional processing" {
    // UTS#46 non-transitional preserves ß rather than mapping to ss.
    const out = try toAscii(testing.allocator, "faß.de");
    defer testing.allocator.free(out);
    try testing.expectString("xn--fa-hia.de", out);
}

test "idna: snowman emoji host" {
    const snowman = "\xe2\x98\x83"; // U+2603
    const out = try toAscii(testing.allocator, snowman);
    defer testing.allocator.free(out);
    try testing.expectString("xn--n3h", out);
}
