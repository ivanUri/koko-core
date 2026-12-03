//! Independent executable consumer: no koko umbrella, CLI, CDP or MCP entry.
const std = @import("std");
const engine = @import("koko_engine");

pub fn main(init: std.process.Init) !void {
    engine.io.set(init.io);
    engine.io.setEnviron(init.environ_map);
    const allocator = std.heap.c_allocator;
    var args = try std.process.Args.Iterator.initAllocator(init.minimal.args, allocator);
    defer args.deinit();
    _ = args.next();
    const url = args.next() orelse return error.MissingFixtureUrl;
    const profile = args.next() orelse return error.MissingProfileDirectory;
    if (args.next() != null) return error.UnexpectedArgument;
    if (!std.mem.startsWith(u8, url, "http://127.0.0.1:")) return error.NonLoopbackFixture;

    const config = try allocator.create(engine.Config);
    defer allocator.destroy(config);
    try config.initInPlace(allocator, "koko-engine-smoke", .{ .fetch = .{
        .url = url,
        .user_data_dir = profile,
    } });
    defer config.deinit(allocator);
    const app = try engine.App.init(allocator, config);
    defer app.deinit();

    // Network loop on main; Browser/V8 entirely on one worker.
    var failure: ?anyerror = null;
    const worker = try std.Thread.spawn(.{}, run, .{ app, url, &failure });
    app.network.run();
    worker.join();
    if (failure) |err| return err;
    std.debug.print("KOKO_ENGINE_SMOKE_PASS\n", .{});
}

fn run(app: *engine.App, url: [:0]const u8, failure: *?anyerror) void {
    defer app.network.stop();
    exercise(app, url) catch |err| {
        failure.* = err;
    };
}

fn exercise(app: *engine.App, url: [:0]const u8) !void {
    const notification = try engine.Notification.init(app.allocator);
    defer notification.deinit();
    var browser: engine.Browser = undefined;
    try browser.init(app, .{}, null);
    defer browser.deinit();
    const session = try browser.newSession(notification);
    const runtime = engine.Runtime.init(session);

    const page = try runtime.newPage();
    try page.goto(url);
    if (try page.wait(.{ .ms = 5000, .until = .load }) != .completed) return error.LoadNotCompleted;
    const title = try page.evalString(app.allocator, "document.title");
    defer app.allocator.free(title);
    if (!std.mem.eql(u8, title, "Koko engine fixture")) return error.UnexpectedTitle;
    const value = try page.evalString(app.allocator, "document.body.dataset.ready");
    defer app.allocator.free(value);
    if (!std.mem.eql(u8, value, "yes")) return error.ScriptNotExecuted;

    var html = std.Io.Writer.Allocating.init(app.allocator);
    defer html.deinit();
    try page.content(&html.writer);
    if (std.mem.indexOf(u8, html.written(), "engine-embedder-marker") == null) return error.MissingDomContent;

    // Reserve an ID through the same allocator used by child frames/workers.
    // Root document replacement must preserve both root identity and the
    // high-water mark, even when it destroys the active Page immediately.
    const reserved_id = session.nextFrameId();
    try page.goto("about:blank");
    if (try page.wait(.{ .ms = 5000, .until = .load }) != .completed) return error.NavigationNotCompleted;
    if (session.nextFrameId() <= reserved_id) return error.FrameIdentityReusedAcrossNavigation;
    const body = try page.evalString(app.allocator, "document.body.textContent");
    defer app.allocator.free(body);
    if (body.len != 0) return error.PreviousDocumentRetained;

    try page.close();
    if (runtime.currentPage() != null) return error.PageStillOpen;
    if (page.content(&html.writer)) |_| {
        return error.StaleHandleAccepted;
    } else |err| {
        if (err != error.StalePage) return err;
    }
    const replacement = try runtime.newPage();
    if (replacement.frame_id <= reserved_id) return error.FrameIdentityReused;
    if (page.content(&html.writer)) |_| {
        return error.StaleHandleAccepted;
    } else |err| {
        if (err != error.StalePage) return err;
    }
    if (page.close()) |_| {
        return error.StaleHandleAccepted;
    } else |err| {
        if (err != error.StalePage) return err;
    }
    try replacement.close();
}
