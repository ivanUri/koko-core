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
const log = @import("../../../support/log.zig");

const URL = @import("../../../core/browser/URL.zig");
const Robots = @import("../Robots.zig");
const Client = @import("../../../core/browser/HttpClient.zig").Client;
const Request = @import("../../../core/browser/HttpClient.zig").Request;
const Response = @import("../../../core/browser/HttpClient.zig").Response;
const Layer = @import("../../../core/browser/HttpClient.zig").Layer;
const Forward = @import("Forward.zig");
const HttpProfile = @import("../../profile/HttpProfile.zig");

const RobotsLayer = @This();

next: Layer = undefined,
allocator: std.mem.Allocator,
pending: std.StringHashMapUnmanaged(std.ArrayList(Request)) = .empty,

pub fn layer(self: *RobotsLayer) Layer {
    return .{
        .ptr = self,
        .vtable = &.{
            .request = request,
        },
    };
}

pub fn deinit(self: *RobotsLayer, allocator: std.mem.Allocator) void {
    var it = self.pending.iterator();
    while (it.next()) |entry| {
        entry.value_ptr.deinit(allocator);
    }
    self.pending.deinit(allocator);
}

fn request(ptr: *anyopaque, client: *Client, req: Request) anyerror!void {
    const self: *RobotsLayer = @ptrCast(@alignCast(ptr));

    const arena = req.params.arena;
    const robots_url = try URL.getRobotsUrl(arena, req.params.url);

    if (client.network.robot_store.get(robots_url)) |robot_entry| {
        switch (robot_entry) {
            .present => |robots| {
                const path = URL.getPathname(req.params.url);

                if (!robots.isAllowed(path)) {
                    log.warn(.http, "blocked by robots", .{ .url = req.params.url });
                    return error.RobotsBlocked;
                }
            },
            .absent => {},
        }
        return self.next.request(client, req);
    }

    return self.fetchRobotsThenRequest(client, robots_url, req);
}

fn fetchRobotsThenRequest(
    self: *RobotsLayer,
    client: *Client,
    robots_url: [:0]const u8,
    req: Request,
) !void {
    const entry = try self.pending.getOrPut(self.allocator, robots_url);

    if (!entry.found_existing) {
        errdefer std.debug.assert(self.pending.remove(robots_url));
        entry.value_ptr.* = .empty;

        // This arena is later owned by the Request. It does not need to be cleaned up by us because
        // it will be cleaned up by the `Transfer.deinit()` or any `Request.deinit()` called on any sublayers.
        const new_arena = try client.network.app.arena_pool.acquire(.small, "RobotsLayer.RobotsContext");
        errdefer client.network.app.arena_pool.release(new_arena);

        const robots_ctx = try new_arena.create(RobotsContext);
        robots_ctx.* = .{
            .layer = self,
            .client = client,
            .arena = new_arena,
            .robots_url = robots_url,
            .buffer = .empty,
        };

        var headers = try client.newHeaders();
        // HttpClient owns the list only after request() succeeds.
        errdefer headers.deinit();
        // robots.txt is fetched by the engine, so no realm adds browser headers.
        try HttpProfile.addDefaultUserAgent(&headers, client.getUserAgentHeader());
        log.debug(.browser, "fetching robots.txt", .{ .robots_url = robots_url });

        try self.next.request(client, .{
            .ctx = robots_ctx,
            .params = .{
                // We have to do this ourselves because we are not going through the top level `request`.
                .arena = new_arena,
                .request_id = client.incrReqId(),
                .url = robots_url,
                .method = .GET,
                .headers = headers,
                .frame_id = req.params.frame_id,
                .attribution_frame = req.params.attribution_frame,
                .loader_id = req.params.loader_id,
                .cookie_jar = req.params.cookie_jar,
                .cookie_origin = req.params.cookie_origin,
                .top_level_cookie_url = req.params.top_level_cookie_url,
                .notification = req.params.notification,
                .resource_type = .fetch,
            },
            .header_callback = RobotsContext.headerCallback,
            .data_callback = RobotsContext.dataCallback,
            .done_callback = RobotsContext.doneCallback,
            .error_callback = RobotsContext.errorCallback,
            .shutdown_callback = RobotsContext.shutdownCallback,
        });
    }

    try entry.value_ptr.append(self.allocator, req);
}

fn allowsUrl(robots: ?Robots, url: [:0]const u8) bool {
    const rules = robots orelse return true;
    return rules.isAllowed(URL.getPathname(url));
}

/// Every queued request is judged by its own path. A missing or unparsable
/// robots.txt allows everything.
fn flushPending(self: *RobotsLayer, client: *Client, robots_url: [:0]const u8) void {
    var queued = self.pending.fetchRemove(robots_url) orelse
        @panic("RobotsLayer.flushPending: missing queue");
    defer queued.value.deinit(self.allocator);

    const entry = client.network.robot_store.get(robots_url);

    for (queued.value.items) |queued_req| {
        const robots: ?Robots = if (entry) |found| switch (found) {
            .present => |present| present,
            .absent => null,
        } else null;
        if (!allowsUrl(robots, queued_req.params.url)) {
            log.warn(.http, "blocked by robots", .{ .url = queued_req.params.url });
            defer client.deinitRequest(queued_req);
            queued_req.error_callback(queued_req.ctx, error.RobotsBlocked);
        } else {
            self.next.request(client, queued_req) catch |e| {
                defer client.deinitRequest(queued_req);
                queued_req.error_callback(queued_req.ctx, e);
            };
        }
    }
}

fn flushPendingShutdown(self: *RobotsLayer, robots_url: [:0]const u8, client: *Client) void {
    var queued = self.pending.fetchRemove(robots_url) orelse
        @panic("RobotsLayer.flushPendingShutdown: missing queue");
    defer queued.value.deinit(self.allocator);

    for (queued.value.items) |queued_req| {
        defer client.deinitRequest(queued_req);
        if (queued_req.shutdown_callback) |cb| cb(queued_req.ctx);
    }
}

const RobotsContext = struct {
    layer: *RobotsLayer,
    arena: std.mem.Allocator,
    client: *Client,
    robots_url: [:0]const u8,
    buffer: std.ArrayList(u8),
    status: u16 = 0,

    fn deinit(self: *RobotsContext) void {
        self.buffer.deinit(self.layer.allocator);
        self.layer.allocator.destroy(self);
    }

    fn headerCallback(response: Response) anyerror!bool {
        const self: *RobotsContext = @ptrCast(@alignCast(response.ctx));
        switch (response.inner) {
            .transfer => |t| {
                if (t.response_header) |hdr| {
                    log.debug(.browser, "robots status", .{ .status = hdr.status, .robots_url = self.robots_url });
                    self.status = hdr.status;
                }
                if (t.getContentLength()) |cl| {
                    try self.buffer.ensureTotalCapacity(self.arena, cl);
                }
            },
            else => {},
        }
        return true;
    }

    fn dataCallback(response: Response, data: []const u8) anyerror!void {
        const self: *RobotsContext = @ptrCast(@alignCast(response.ctx));
        try self.buffer.appendSlice(self.arena, data);
    }

    fn doneCallback(ctx_ptr: *anyopaque) anyerror!void {
        const self: *RobotsContext = @ptrCast(@alignCast(ctx_ptr));
        const l = self.layer;
        const client = self.client;
        const robots_url = self.robots_url;

        const network = client.network;

        switch (self.status) {
            200 => {
                if (self.buffer.items.len > 0) {
                    const robots: ?Robots = network.robot_store.robotsFromBytes(
                        network.config.http_headers.user_agent,
                        self.buffer.items,
                    ) catch blk: {
                        log.warn(.browser, "failed to parse robots", .{ .robots_url = robots_url });
                        try network.robot_store.putAbsent(robots_url);
                        break :blk null;
                    };
                    if (robots) |r| {
                        try network.robot_store.put(robots_url, r);
                    }
                }
            },
            404 => {
                log.debug(.http, "robots not found", .{ .url = robots_url });
                try network.robot_store.putAbsent(robots_url);
            },
            else => {
                log.debug(.http, "unexpected status on robots", .{
                    .url = robots_url,
                    .status = self.status,
                });
                try network.robot_store.putAbsent(robots_url);
            },
        }

        l.flushPending(client, robots_url);
    }

    fn errorCallback(ctx_ptr: *anyopaque, err: anyerror) void {
        const self: *RobotsContext = @ptrCast(@alignCast(ctx_ptr));
        const l = self.layer;
        const client = self.client;
        const robots_url = self.robots_url;

        log.warn(.http, "robots fetch failed", .{ .err = err });
        l.flushPending(client, robots_url);
    }

    fn shutdownCallback(ctx_ptr: *anyopaque) void {
        const self: *RobotsContext = @ptrCast(@alignCast(ctx_ptr));
        const l = self.layer;
        const client = self.client;
        const robots_url = self.robots_url;

        log.debug(.http, "robots fetch shutdown", .{});
        l.flushPendingShutdown(robots_url, client);
    }
};

test "robots: each queued URL is judged by its own path" {
    var robots = try Robots.fromBytes(std.testing.allocator, "Koko", "User-agent: *\nDisallow: /private/\n");
    defer robots.deinit(std.testing.allocator);

    try std.testing.expect(allowsUrl(robots, "http://example.test/ok"));
    try std.testing.expect(!allowsUrl(robots, "http://example.test/private/x"));
    try std.testing.expect(allowsUrl(null, "http://example.test/private/x"));
}

const testing = @import("../../../testing/testing.zig");

test "RobotsLayer: the robots.txt request carries a User-Agent" {
    const Capture = struct {
        user_agents: usize = 0,

        fn layer(self: *@This()) Layer {
            return .{ .ptr = self, .vtable = &.{ .request = capture } };
        }

        fn capture(ptr: *anyopaque, client: *Client, req: Request) anyerror!void {
            const self: *@This() = @ptrCast(@alignCast(ptr));
            var it = req.params.headers.iterator();
            while (it.next()) |header| {
                if (std.ascii.eqlIgnoreCase(header.name, "User-Agent")) self.user_agents += 1;
            }
            client.deinitRequest(req);
        }
    };

    const client = &testing.test_browser.http_client;
    var captured: Capture = .{};
    var robots: RobotsLayer = .{ .allocator = testing.allocator, .next = captured.layer() };
    defer robots.deinit(testing.allocator);

    try robots.fetchRobotsThenRequest(client, "http://127.0.0.1/robots.txt", .{
        .params = .{
            .frame_id = 1,
            .loader_id = 1,
            .method = .GET,
            .url = "http://127.0.0.1/page",
            .headers = .initEmpty(),
            .cookie_jar = null,
            .cookie_origin = "http://127.0.0.1/",
            .resource_type = .fetch,
            .notification = testing.test_notification,
        },
        .header_callback = undefined,
        .data_callback = undefined,
        .done_callback = undefined,
        .error_callback = undefined,
    });

    try testing.expectEqual(1, captured.user_agents);
}
