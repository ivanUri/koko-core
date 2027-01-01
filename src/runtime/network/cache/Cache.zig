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
const Http = @import("../http.zig");
const datetime = @import("../../../support/datetime.zig");
const FsCache = @import("FsCache.zig");

const log = @import("../../../support/log.zig");

/// A browser-wide cache for resources across the network.
/// This mostly conforms to RFC9111 with regards to caching behavior.
pub const Cache = @This();

kind: union(enum) {
    fs: FsCache,
},

pub fn deinit(self: *Cache) void {
    return switch (self.kind) {
        inline else => |*c| c.deinit(),
    };
}

pub fn get(self: *Cache, arena: std.mem.Allocator, req: CacheRequest) ?CachedResponse {
    return switch (self.kind) {
        inline else => |*c| c.get(arena, req),
    };
}

pub fn getStale(self: *Cache, arena: std.mem.Allocator, req: CacheRequest) ?CachedResponse {
    return switch (self.kind) {
        inline else => |*c| c.getStale(arena, req),
    };
}

pub fn put(self: *Cache, metadata: CachedMetadata, body: []const u8) !void {
    return switch (self.kind) {
        inline else => |*c| c.put(metadata, body),
    };
}

/// Largest body worth retaining for put.
pub fn maxEntrySize(self: *const Cache) usize {
    return switch (self.kind) {
        inline else => |*c| c.max_entry_bytes,
    };
}

/// Remove a cached entry for `url`. No-ops if the entry doesn't exist.
pub fn evict(self: *Cache, url: []const u8) void {
    return switch (self.kind) {
        inline else => |*c| c.evict(url),
    };
}

pub const CacheControl = struct {
    max_age: u64 = 0,
    no_cache: bool = false,
    must_revalidate: bool = false,
    /// The response is for one user only: reuse needs the same credentials.
    private: bool = false,
    /// The response may be given to any requester, whatever its credentials.
    public: bool = false,
    /// `max_age` was stated by the response (max-age or Expires).
    has_max_age: bool = false,
    /// `max_age` was estimated from Last-Modified.
    heuristic: bool = false,

    pub fn isFresh(self: CacheControl, age: u64) bool {
        if (self.no_cache) return false;
        return age < self.max_age;
    }

    pub fn parse(value: []const u8) ?CacheControl {
        var cc: CacheControl = .{};

        var iter = std.mem.splitScalar(u8, value, ',');
        while (iter.next()) |part| {
            const stripped = std.mem.trim(u8, part, &std.ascii.whitespace);

            var buf: [24]u8 = undefined;
            const len = @min(buf.len, stripped.len);
            const directive = std.ascii.lowerString(buf[0..len], stripped[0..len]);

            if (std.mem.eql(u8, directive, "no-store")) {
                return null;
            }
            if (std.mem.eql(u8, directive, "public")) {
                cc.public = true;
                continue;
            }
            if (std.mem.startsWith(u8, directive, "private")) {
                cc.private = true;
                continue;
            }
            if (std.mem.startsWith(u8, directive, "no-cache")) {
                cc.no_cache = true;
                continue;
            }
            if (std.mem.eql(u8, directive, "must-revalidate")) {
                cc.must_revalidate = true;
                continue;
            }

            // s-maxage addresses shared caches only; this is a user agent cache.
            if (std.mem.startsWith(u8, directive, "max-age=")) {
                // Invalid freshness information means already stale.
                cc.max_age = std.fmt.parseInt(u64, directive[8..], 10) catch 0;
                cc.has_max_age = true;
            }
        }

        return cc;
    }
};

fn httpDate(value: ?[]const u8) ?i64 {
    const parsed = datetime.DateTime.parseRFC822(value orelse return null) catch return null;
    return parsed.unix(.seconds);
}

/// Freshness of a response for a private (user agent) cache, RFC 9111 4.2:
/// max-age, then Expires, then a tenth of the time since Last-Modified.
/// Null when the response forbids storing.
pub fn freshness(
    cache_control: ?[]const u8,
    expires: ?[]const u8,
    date: ?[]const u8,
    last_modified: ?[]const u8,
    now: i64,
) ?CacheControl {
    var cc: CacheControl = if (cache_control) |value| CacheControl.parse(value) orelse return null else .{};
    if (cc.has_max_age) return cc;

    const served_at = httpDate(date) orelse now;
    if (expires) |value| {
        cc.has_max_age = true;
        // An unparsable Expires, such as "0", is in the past.
        cc.max_age = if (httpDate(value)) |at| @intCast(@max(0, at - served_at)) else 0;
    } else if (httpDate(last_modified)) |modified| {
        cc.max_age = @intCast(@divTrunc(@max(0, served_at - modified), 10));
        cc.heuristic = cc.max_age > 0;
    }
    return cc;
}

pub const CachedMetadata = struct {
    url: [:0]const u8,
    content_type: []const u8,

    status: u16,
    stored_at: i64,
    age_at_store: u64,

    cache_control: CacheControl,
    /// Response Headers
    headers: []const Http.Header,

    /// These are Request Headers used by Vary.
    vary_headers: []const Http.Header,

    /// Fingerprint of the credentials that obtained a per-user response.
    /// Null when any request may reuse the entry.
    credentials: ?[]const u8 = null,

    etag: ?[]const u8 = null,
    last_modified: ?[]const u8 = null,

    pub fn hasValidators(self: CachedMetadata) bool {
        return self.etag != null or self.last_modified != null;
    }

    pub fn responseAge(self: CachedMetadata, timestamp: i64) u64 {
        const age = (timestamp - self.stored_at) + @as(i64, @intCast(self.age_at_store));
        if (age < 0) return 0;
        return @intCast(age);
    }

    pub fn format(self: CachedMetadata, writer: *std.Io.Writer) !void {
        try writer.print("url={s} | status={d} | content_type={s} | max_age={d} | vary=[", .{
            self.url,
            self.status,
            self.content_type,
            self.cache_control.max_age,
        });

        // Logging all headers gets pretty verbose...
        // so we just log the Vary ones that matter for caching.

        if (self.vary_headers.len > 0) {
            for (self.vary_headers, 0..) |hdr, i| {
                if (i > 0) try writer.print(", ", .{});
                try writer.print("{s}: {s}", .{ hdr.name, hdr.value });
            }
        }
        try writer.print("]", .{});
    }
};

pub const CacheRequest = struct {
    url: []const u8,
    timestamp: i64,
    request_headers: []const Http.Header,
    credentials: []const u8 = "",
};

pub const CachedData = union(enum) {
    buffer: []const u8,
    file: struct {
        file: std.Io.File,
        offset: usize,
        len: usize,
    },

    pub fn format(self: CachedData, writer: *std.Io.Writer) !void {
        switch (self) {
            .buffer => |buf| try writer.print("buffer({d} bytes)", .{buf.len}),
            .file => |f| try writer.print("file(offset={d}, len={d} bytes)", .{ f.offset, f.len }),
        }
    }
};

pub const CachedResponse = struct {
    metadata: CachedMetadata,
    data: CachedData,

    pub fn format(self: *const CachedResponse, writer: *std.Io.Writer) !void {
        try writer.print("metadata=(", .{});
        try self.metadata.format(writer);
        try writer.print("), data=", .{});
        try self.data.format(writer);
    }
};

pub fn tryCache(
    arena: std.mem.Allocator,
    timestamp: i64,
    url: [:0]const u8,
    status: u16,
    content_type: ?[]const u8,
    cache_control: ?[]const u8,
    vary: ?[]const u8,
    age: ?[]const u8,
    etag: ?[]const u8,
    last_modified: ?[]const u8,
    has_set_cookie: bool,
    has_authorization: bool,
    expires: ?[]const u8,
    date: ?[]const u8,
) !?CachedMetadata {
    if (status != 200) {
        log.debug(.cache, "no store", .{ .url = url, .code = status, .reason = "status" });
        return null;
    }
    if (has_set_cookie) {
        log.debug(.cache, "no store", .{ .url = url, .reason = "has_cookies" });
        return null;
    }
    if (has_authorization) {
        log.debug(.cache, "no store", .{ .url = url, .reason = "has_authorization" });
        return null;
    }
    if (vary) |v| if (std.mem.eql(u8, v, "*")) {
        log.debug(.cache, "no store", .{ .url = url, .vary = v, .reason = "vary" });
        return null;
    };
    const cc = freshness(cache_control, expires, date, last_modified, timestamp) orelse {
        log.debug(.cache, "no store", .{ .url = url, .reason = "cache control" });
        return null;
    };
    // An entry that is never fresh is only useful if it can be revalidated.
    if ((cc.no_cache or cc.max_age == 0) and etag == null and last_modified == null) {
        log.debug(.cache, "no store", .{ .url = url, .reason = "no freshness or validator" });
        return null;
    }

    return .{
        .url = try std.fmt.allocPrintSentinel(arena, "{s}", .{url}, 0),
        .content_type = if (content_type) |ct| try arena.dupe(u8, ct) else "application/octet-stream",
        .status = status,
        .stored_at = timestamp,
        .age_at_store = if (age) |a| std.fmt.parseInt(u64, a, 10) catch 0 else 0,
        .cache_control = cc,
        .headers = &.{},
        .vary_headers = &.{},
        .etag = if (etag) |e| try arena.dupe(u8, e) else null,
        .last_modified = if (last_modified) |lm| try arena.dupe(u8, lm) else null,
    };
}
const testing = @import("../../../testing/testing.zig");
test "Cache: CacheControl.parse" {
    try testing.expectEqual(300, CacheControl.parse("max-age=300").?.max_age);

    try testing.expectEqual(300, CacheControl.parse("Max-Age=300").?.max_age);
    try testing.expectEqual(300, CacheControl.parse("MAX-AGE=300").?.max_age);

    try testing.expectEqual(300, CacheControl.parse("public, max-age=300").?.max_age);
    try testing.expectEqual(300, CacheControl.parse("  max-age=300  ").?.max_age);

    try testing.expectEqual(300, CacheControl.parse("max-age=300, s-maxage=600").?.max_age);
    try testing.expectEqual(0, CacheControl.parse("s-maxage=600, max-age=0").?.max_age);
    try testing.expect(!CacheControl.parse("s-maxage=600").?.has_max_age);

    try testing.expectEqual(null, CacheControl.parse("no-store"));
    try testing.expect(CacheControl.parse("no-cache").?.no_cache);
    try testing.expect(CacheControl.parse("private").?.private);
    try testing.expectEqual(null, CacheControl.parse("max-age=300, no-store"));
    try testing.expectEqual(300, CacheControl.parse("no-cache, max-age=300").?.max_age);
    try testing.expect(CacheControl.parse("no-cache, max-age=300").?.no_cache);
    try testing.expect(CacheControl.parse("Private, max-age=300").?.private);

    try testing.expect(CacheControl.parse("max-age=0").?.has_max_age);
    try testing.expect(!CacheControl.parse("public").?.has_max_age);
    try testing.expect(!CacheControl.parse("").?.has_max_age);

    try testing.expectEqual(0, CacheControl.parse("max-age=abc").?.max_age);
    try testing.expectEqual(0, CacheControl.parse("max-age=").?.max_age);
}

test "Cache: freshness from max-age, Expires and Last-Modified" {
    const date = "Fri, 01 Jan 2027 10:00:00 GMT";
    const later = "Fri, 01 Jan 2027 11:00:00 GMT";
    const earlier = "Fri, 01 Jan 2027 00:00:00 GMT";

    try testing.expectEqual(3600, freshness(null, later, date, null, 0).?.max_age);
    try testing.expectEqual(60, freshness("max-age=60", later, date, null, 0).?.max_age);
    try testing.expectEqual(0, freshness(null, "0", date, earlier, 0).?.max_age);
    const guessed = freshness("public", null, date, earlier, 0).?;
    try testing.expectEqual(3600, guessed.max_age);
    try testing.expect(guessed.heuristic);
    try testing.expectEqual(null, freshness("no-store", later, date, null, 0));
}

test "Cache: tryCache stores ETag without Cache-Control" {
    const allocator = testing.allocator;
    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    const meta = try tryCache(
        arena.allocator(),
        0,
        "http://example.com/",
        200,
        "text/plain",
        null,
        null,
        null,
        "\"abc\"",
        null,
        false,
        false,
        null,
        null,
    );
    try testing.expect(meta != null);
    try testing.expect(!meta.?.cache_control.isFresh(0));
    try testing.expectEqualStrings("\"abc\"", meta.?.etag.?);
}
