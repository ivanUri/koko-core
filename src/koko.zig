const std = @import("std");
pub const Engine = @import("engine.zig");
/// Borrowed embedder API; legacy internal exports below remain unchanged.
pub const Runtime = @import("public/Runtime.zig").Runtime;
pub const Embedder = struct {
    pub const Runtime = @import("public/Runtime.zig").Runtime;
    pub const Browser = @import("public/Browser.zig").Browser;
    pub const Session = @import("public/Session.zig").Session;
    pub const Page = @import("public/Frame.zig").Frame;
};
pub const Browser = @import("core/browser/Browser.zig");
pub const Session = @import("core/browser/Session.zig");
pub const Frame = @import("core/browser/Frame.zig");
pub const SelectorEngine = @import("core/browser/selector/SelectorEngine.zig");
pub const ActionResolver = @import("core/browser/selector/ActionResolver.zig");
pub const LayoutEngine = @import("core/layout/LayoutEngine.zig").LayoutEngine;
pub const Config = @import("runtime/Config.zig");
pub const RealmLifecycleKernel = @import("runtime/RealmLifecycleKernel.zig");
pub const App = @import("runtime/App.zig");
pub const Network = @import("runtime/network/Network.zig");
pub const Notification = @import("runtime/Notification.zig");
pub const cookies = @import("runtime/cookies.zig");
pub const profile_session = @import("runtime/profile_session.zig");
pub const profile_cmd = @import("runtime/profile_cmd.zig");
pub const Server = @import("adapters/server/Server.zig");
pub const io = @import("support/io.zig");
pub const sync = @import("support/sync.zig");
pub const net = @import("support/net.zig");
pub const timer = @import("support/timer.zig");
pub const log = @import("support/log.zig");
pub const activity = @import("support/activity.zig");
pub const crash_handler = @import("support/crash_handler.zig");
pub const String = @import("support/string.zig").String;
pub const js = @import("core/js/js.zig");
pub const dump = @import("core/browser/dump.zig");
pub const markdown = @import("core/browser/markdown.zig");
pub const markdown_external = @import("core/browser/markdown_external.zig");
pub const integrations = @import("integrations.zig");
pub const webidl_native = @import("core/js/webidl_native.zig");
pub const websocket_protocol = @import("runtime/network/WebSocketProtocol.zig");
pub const links = @import("core/browser/links.zig");
pub const actions = @import("core/browser/actions.zig");
pub const forms = @import("core/browser/forms.zig");
pub const interactive = @import("core/browser/interactive.zig");
pub const structured_data = @import("core/browser/structured_data.zig");
pub const SemanticTree = @import("core/semantic/SemanticTree.zig");
pub const Extractor = @import("core/semantic/Extractor.zig");
pub const CDP = @import("protocols/cdp/CDP.zig");
pub const MCP = @import("protocols/mcp.zig");
pub const mcp = @import("protocols/mcp.zig");
pub const ToolRegistry = @import("protocols/automation/ToolRegistry.zig");
pub const ActionJournal = @import("protocols/automation/ActionJournal.zig");
pub const WorkflowRunner = @import("protocols/automation/WorkflowRunner.zig");
pub const URL = @import("core/browser/URL.zig");
pub const build_config = @import("build_config");

test "storage modules" {
    _ = @import("support/byte_pool.zig");
    _ = @import("core/webapi/modules/element/html/SrcSet.zig");
    _ = @import("runtime/storage/sqlite/Sqlite.zig");
    _ = @import("runtime/storage/sqlite/Store.zig");
}

pub const FetchOpts = struct {
    wait_ms: u32 = 0,
    wait_until: Config.WaitUntil = .done,
    /// Keep pumping the page after the requested lifecycle milestone so
    /// Observatory can show a live document while background work continues.
    observe_ms: u32 = 0,
    expand_lazy: bool = false,
    max_scrolls: u32 = 80,
    scroll_settle_ms: u32 = 250,
    wait_script: ?[:0]const u8 = null,
    inject_script: ?[:0]const u8 = null,
    wait_selector: ?[:0]const u8 = null,
    click_selector: ?[:0]const u8 = null,
    wait_selector_deep: ?[:0]const u8 = null,
    click_selector_deep: ?[:0]const u8 = null,
    /// Bounded event-loop observation after an input action.
    action_settle_ms: u32 = 500,
    click_offset_x: u16 = 28,
    click_offset_y: ?u16 = null,
    dump_mode: ?Config.DumpFormat = null,
    dump: dump.Opts = .{},
    writer: ?*std.Io.Writer = null,
    dump_html_file: ?[]const u8 = null,
    dump_response_html_file: ?[]const u8 = null,
};

const ProgressSnapshot = struct {
    path: []const u8,
    dump: dump.Opts,
};

/// Serialize the current DOM to the export sidecar while Runner is still
/// waiting. The bridge treats this file as a best-effort live preview and the
/// final fetch dump rewrites it with the authoritative snapshot.
fn writeProgressSnapshot(context: *anyopaque, frame: *Frame) void {
    const progress: *ProgressSnapshot = @ptrCast(@alignCast(context));
    const process_io = io.get();
    const file = std.Io.Dir.cwd().createFile(process_io, progress.path, .{ .truncate = true }) catch return;
    defer file.close(process_io);
    var writer = file.writer(process_io, &.{});
    var opts = progress.dump;
    // Repeated progress snapshots must not mutate the live document by adding
    // a new <base> element on every tick. The final snapshot still honours the
    // caller's dump options below.
    opts.with_base = false;
    dump.root(frame.document, opts, &writer.interface, frame) catch return;
    writer.interface.flush() catch {};
}

pub fn fetch(_: *App, browser: *Browser, url: [:0]const u8, opts: FetchOpts) !void {
    if (opts.click_selector != null and opts.click_selector_deep != null) return error.ConflictingClickSelectors;
    if (opts.wait_selector != null and opts.wait_selector_deep != null) return error.ConflictingWaitSelectors;
    const session = if (browser.session) |*session| session else return error.SessionNotAvailable;
    session.injected_script = opts.inject_script;
    session.fetch_response_html_file = opts.dump_response_html_file;
    defer session.fetch_response_html_file = null;
    log.debug(.app, "fetch create page", .{ .url = url });
    const frame = try session.createPage();
    log.debug(.app, "fetch navigate start", .{ .url = url });
    try frame.navigate(url, .{});
    log.debug(.app, "fetch navigate submitted", .{ .url = url, .frame_url = frame.url });

    // A page with long-lived reCAPTCHA/analytics activity may never reach the
    // requested wait state. Application telemetry is still useful in that
    // case, so capture the browser state accumulated so far before returning
    // a wait/action error.
    var application_snapshot_emitted = false;
    errdefer if (!application_snapshot_emitted and !browser.isHostTerminationRequested()) {
        if (session.currentFrame()) |live_frame| {
            session.emitApplicationStorageSnapshot(live_frame);
            profile_session.saveExecutionCheckpoint(session, live_frame.url);
        }
    };

    var runner = try session.runner(.{});
    // Track the stage of CLI failures without changing any wait or action
    // semantics. Do not log user-supplied scripts or selector contents here.
    const diagnostic_started = @import("support/datetime.zig").milliTimestamp(.monotonic);
    var diagnostic_stage: []const u8 = "document_wait";
    errdefer {
        log.warn(.app, "fetch stage failed", .{
            .stage = diagnostic_stage,
            .elapsed_ms = @import("support/datetime.zig").milliTimestamp(.monotonic) -| diagnostic_started,
            .wait_ms = opts.wait_ms,
        });
    }
    var progress: ?ProgressSnapshot = if (opts.dump_html_file) |path| .{
        .path = path,
        .dump = opts.dump,
    } else null;
    // An action export is a final result, not a progress preview. A failed
    // action must never leave a newly written pre-action HTML snapshot.
    if (opts.click_selector == null and opts.click_selector_deep == null) if (progress) |*snapshot| {
        runner.setProgressHook(.{
            .context = snapshot,
            .callback = writeProgressSnapshot,
            .interval_ms = 250,
        });
    };
    log.debug(.app, "fetch wait start", .{ .url = url, .wait_ms = opts.wait_ms, .wait_until = opts.wait_until });
    const wait_outcome = try runner.waitWithOutcome(.{ .ms = opts.wait_ms, .until = opts.wait_until });
    log.info(.app, "fetch lifecycle outcome", .{ .outcome = wait_outcome, .until = opts.wait_until });
    if (browser.isHostTerminationRequested()) return error.HostTerminationRequested;
    diagnostic_stage = "background_observation";
    if (opts.observe_ms > 0 and wait_outcome == .completed) {
        log.info(.app, "fetch background observe start", .{ .observe_ms = opts.observe_ms });
        const observe_started = @import("support/datetime.zig").milliTimestamp(.monotonic);
        try runner.pumpFor(opts.observe_ms);
        if (browser.isHostTerminationRequested()) return error.HostTerminationRequested;
        log.info(.app, "fetch background observe done", .{ .elapsed_ms = @import("support/datetime.zig").milliTimestamp(.monotonic) -| observe_started });
    }
    diagnostic_stage = "lazy_expansion";
    if (opts.expand_lazy) {
        log.debug(.app, "fetch expand lazy start", .{ .url = url, .max_scrolls = opts.max_scrolls, .settle_ms = opts.scroll_settle_ms });
        try runner.expandLazy(.{
            .max_scrolls = opts.max_scrolls,
            .settle_ms = opts.scroll_settle_ms,
        });
        log.debug(.app, "fetch expand lazy done", .{ .url = url });
    }
    diagnostic_stage = "active_document";
    const active_frame = session.currentFrame() orelse return error.SessionNotAvailable;
    log.debug(.app, "fetch wait done", .{ .url = url, .frame_url = active_frame.url });
    diagnostic_stage = "selector_wait";
    if (opts.wait_selector) |selector| {
        log.debug(.app, "fetch wait selector start", .{ .url = url, .selector = selector, .wait_ms = opts.wait_ms });
        _ = try runner.waitForSelector(selector, opts.wait_ms);
        log.debug(.app, "fetch wait selector done", .{ .url = url, .selector = selector });
    }
    diagnostic_stage = "deep_selector_wait";
    if (opts.wait_selector_deep) |selector| {
        _ = try runner.waitForSelectorDeep(selector, opts.wait_ms);
    }
    diagnostic_stage = "deep_action_lookup";
    if (opts.click_selector_deep) |selector| {
        const handle = try runner.waitForSelectorDeep(selector, opts.wait_ms);
        const root_frame = session.currentFrame() orelse return error.SessionNotAvailable;
        diagnostic_stage = "deep_action";
        try ActionResolver.click(root_frame, handle, .{ .scope = .same_origin_frames });
        log.info(.app, "fetch core selector action", .{ .frame_id = handle.frame_id, .node_id = handle.node_id });
    }
    diagnostic_stage = "action_lookup";
    if (opts.click_selector) |selector| {
        log.debug(.app, "fetch click start", .{ .url = url, .selector = selector });
        const el = try runner.waitForSelector(selector, opts.wait_ms);
        diagnostic_stage = "action";
        try el.scrollIntoViewIfNeeded(true, active_frame);
        const rect = el.getBoundingClientRect(active_frame);
        const x = rect.getLeft() + @as(f64, @floatFromInt(opts.click_offset_x));
        const y = rect.getTop() + (@as(f64, @floatFromInt(opts.click_offset_y orelse 0)) + if (opts.click_offset_y == null) rect.getHeight() / 2 else 0);
        log.info(.app, "fetch core click", .{
            .selector = selector,
            .x = x,
            .y = y,
            .left = rect.getLeft(),
            .top = rect.getTop(),
            .width = rect.getWidth(),
            .height = rect.getHeight(),
        });
        try active_frame.triggerMouseClick(x, y);
        log.debug(.app, "fetch click done", .{ .url = url, .selector = selector });
    }
    diagnostic_stage = "action_settle";
    if (opts.click_selector != null or opts.click_selector_deep != null) {
        log.debug(.app, "fetch post action settle", .{ .ms = opts.action_settle_ms });
        try runner.settleAfterAction(opts.action_settle_ms);
    }
    diagnostic_stage = "script_wait";
    if (opts.wait_script) |script| {
        log.debug(.app, "fetch wait script start", .{ .url = url, .wait_ms = opts.wait_ms });
        try runner.waitForScript(script, opts.wait_ms);
        log.debug(.app, "fetch wait script done", .{ .url = url });
    }

    diagnostic_stage = "pre_snapshot_termination_check";
    if (browser.isHostTerminationRequested()) return error.HostTerminationRequested;
    diagnostic_stage = "snapshot_export";
    log.info(.app, "fetch snapshot start", .{});

    // Snapshot browser-owned storage after all requested waits/actions have
    // settled. This powers Observatory's Application panel without exposing
    // secret values in its persisted JSONL telemetry.
    const storage_frame = session.currentFrame() orelse return error.SessionNotAvailable;
    session.emitApplicationStorageSnapshot(storage_frame);
    profile_session.saveExecutionCheckpoint(session, storage_frame.url);
    application_snapshot_emitted = true;

    const dump_frame = session.currentFrame() orelse return error.SessionNotAvailable;
    const report = dump_frame.challengeReport();
    log.info(.app, "challenge status", .{
        .status = @tagName(report.status),
        .http_status = report.httpStatus,
        .recommendation = @tagName(report.recommendation),
        .document_loaded = report.documentLoaded,
        .blocking_confirmed = report.blockingConfirmed,
    });
    const challenge = dump_frame.challengeSnapshot();
    const Provider = @import("core/challenge/Detector.zig").Provider;
    const provider_info = @typeInfo(Provider).@"enum";
    inline for (provider_info.field_names, provider_info.field_values) |name, value| {
        const bits = challenge.evidence[value];
        if (bits != 0) log.info(.app, "challenge provider observed", .{
            .provider = name,
            .iframe = (bits & 1) != 0,
            .script = (bits & 2) != 0,
            .navigation = (bits & 4) != 0,
            .blocking_confirmed = false,
        });
    }
    // Observatory needs the hydrated document, not only the original HTTP
    // response body. Keep the normal stdout dump unchanged and optionally
    // serialize this final DOM to a sidecar file for consumers that need both
    // HTML and Markdown from the same browser run.
    if (opts.dump_html_file) |path| {
        diagnostic_stage = "sidecar_export";
        log.info(.app, "fetch sidecar start", .{});
        const process_io = io.get();
        const file = try std.Io.Dir.cwd().createFile(process_io, path, .{ .truncate = true });
        defer file.close(process_io);
        var file_writer = file.writer(process_io, &.{});
        // Observatory's sidecar is a DOM snapshot, comparable to the HTML
        // exposed by DevTools. Do not inject a synthetic CSSOM stylesheet or
        // flatten shadow roots into it: those are useful for a standalone
        // rendered export, but they are not part of document HTML and can
        // make large SPA pages appear substantially larger than their DOM.
        var dom_snapshot_opts = opts.dump;
        dom_snapshot_opts.include_cssom_snapshot = opts.dump.include_cssom_snapshot and opts.dump.frame_srcdoc;
        dom_snapshot_opts.shadow = .skip;
        try dump.root(dump_frame.document, dom_snapshot_opts, &file_writer.interface, dump_frame);
        try file_writer.interface.flush();
        log.info(.app, "fetch sidecar done", .{});
    }

    const writer = opts.writer orelse return;
    diagnostic_stage = "stdout_export";
    log.info(.app, "fetch dump start", .{ .dump_mode = opts.dump_mode });
    switch (opts.dump_mode orelse return) {
        .html, .wpt => try dump.root(dump_frame.document, opts.dump, writer, dump_frame),
        .markdown => try markdown.dump(dump_frame.document.asNode(), .{}, writer, dump_frame),
        .semantic_tree, .semantic_tree_text => {},
    }
    try writer.flush();
    log.info(.app, "fetch dump done", .{});
}

pub fn RC(comptime T: type) type {
    return struct {
        const Self = @This();

        count: T = 1,

        pub fn init(count: T) Self {
            return .{ .count = count };
        }

        pub fn acquire(self: *Self) void {
            self.count += 1;
        }

        pub fn release(self: *Self, owner: anytype, page: anytype) void {
            self.count -= 1;
            if (self.count == 0) {
                owner.deinit(page);
            }
        }
    };
}

pub fn assert(ok: bool, comptime msg: []const u8, args: anytype) void {
    if (ok) return;
    log.err(.app, msg, args);
    std.debug.assert(ok);
}

test {
    std.testing.refAllDecls(@This());
}
