//! Host-side DOM inspection across explicitly accessible browsing contexts.
//! No JS injection, no layout flush and no input dispatch. Standard DOM
//! querySelector/querySelectorAll retain their existing document scope.
const std = @import("std");
const Frame = @import("../Frame.zig");
const Node = @import("../../webapi/modules/dom/Node.zig");
const IFrame = @import("../../webapi/modules/element/html/IFrame.zig");
const Selector = @import("../../webapi/modules/selector/Selector.zig");
const TreeWalker = @import("../../webapi/modules/dom/TreeWalker.zig").FullExcludeSelf;

pub const QueryScope = enum {
    current_document,
    same_origin_frames,
};

pub const QueryOptions = struct {
    scope: QueryScope = .current_document,
    max_depth: u16 = 16,
    max_results: usize = 1000,
};

/// An identity is scoped to the starting document and owning document.
/// No pointer is retained across event-loop turns or frame navigation.
pub const ElementHandle = struct {
    root_frame_id: u32,
    root_loader_id: u32,
    root_epoch: u64,
    frame_id: u32,
    loader_id: u32,
    document_epoch: u64,
    node_id: u64,
};

/// Borrowed only until the next host/event-loop operation that can mutate DOM.
/// Resolve the handle again after a yield, navigation or lifecycle transition.
pub const ResolvedElement = struct {
    frame: *Frame,
    element: *Node.Element,
};

const max_supported_depth = 64;
const max_supported_results = 10_000;

fn validate(opts: QueryOptions) !void {
    if (opts.max_depth > max_supported_depth or opts.max_results == 0 or
        opts.max_results > max_supported_results) return error.InvalidQueryOptions;
}

fn ready(frame: *Frame) bool {
    return frame.realmReadyForExternalObservers() and frame.document.getDocumentElement() != null;
}

/// Use the same origin/opaque-sandbox gate as HTMLIFrameElement.contentDocument.
/// Do not inspect inaccessible branches, including descendants of those branches.
fn accessibleChild(root: *Frame, parent: *Frame, node: *Node) ?*Frame {
    const iframe = node.is(IFrame) orelse return null;
    if (!node.isConnected() or node.ownerDocument(parent) != parent.document) return null;
    const window = iframe._window orelse return null;
    const child = window._frame;
    if (child.parent != parent or !ready(child)) return null;
    const doc = iframe.getContentDocument(root) orelse return null;
    if (doc != child.document or doc._frame != child) return null;
    return child;
}

fn handleFor(root: *Frame, frame: *Frame, node: *Node) !ElementHandle {
    if (node._selector_node_id == 0 or node._selector_frame_id != frame.frameId() or
        node._selector_loader_id != frame._loader_id)
    {
        if (frame._selector_node_sequence == std.math.maxInt(u64)) return error.SelectorIdentityExhausted;
        frame._selector_node_sequence += 1;
        node._selector_node_id = frame._selector_node_sequence;
        node._selector_frame_id = frame.frameId();
        node._selector_loader_id = frame._loader_id;
    }
    return .{
        .root_frame_id = root.frameId(),
        .root_loader_id = root._loader_id,
        .root_epoch = root.realmEpoch(),
        .frame_id = frame.frameId(),
        .loader_id = frame._loader_id,
        .document_epoch = frame.realmEpoch(),
        .node_id = node._selector_node_id,
    };
}

const Collector = struct {
    allocator: std.mem.Allocator,
    root: *Frame,
    parsed: Selector.Parsed,
    opts: QueryOptions,
    results: std.ArrayList(ElementHandle) = .empty,

    fn full(self: *const Collector) bool {
        return self.results.items.len >= self.opts.max_results;
    }

    // Deterministic document-first order: each document in DOM order, then
    // child frames in host DOM order (depth-first). CSS combinators never
    // cross a document boundary. Selector groups do not duplicate a node.
    fn visit(self: *Collector, frame: *Frame, depth: u16) anyerror!void {
        if (self.full() or !ready(frame)) return;
        const doc = frame.document.asNode();
        var walker = TreeWalker.init(doc, .{});
        while (walker.next()) |node| {
            if (node.is(Node.Element) == null or !node.isConnected()) continue;
            for (self.parsed.selectors) |selector| {
                if (!Selector.List.matches(node, selector, doc, frame)) continue;
                try self.results.append(self.allocator, try handleFor(self.root, frame, node));
                break;
            }
            if (self.full()) return;
        }

        if (self.opts.scope != .same_origin_frames or depth >= self.opts.max_depth) return;
        walker = TreeWalker.init(doc, .{});
        while (walker.next()) |node| {
            const child = accessibleChild(self.root, frame, node) orelse continue;
            try self.visit(child, depth + 1);
            if (self.full()) return;
        }
    }
};

/// Caller owns the returned slice and frees it with allocator.free().
/// Parse exactly once, use the existing selector matcher for each document,
/// and stop when max_results is reached.
pub fn querySelectorAll(root: *Frame, selector: []const u8, opts: QueryOptions, allocator: std.mem.Allocator) ![]ElementHandle {
    try validate(opts);
    if (!ready(root)) return error.DocumentNotReady;
    var scratch = std.heap.ArenaAllocator.init(allocator);
    defer scratch.deinit();
    const parsed = try Selector.parseLeaky(scratch.allocator(), selector);
    var collector = Collector{ .allocator = allocator, .root = root, .parsed = parsed, .opts = opts };
    defer collector.results.deinit(allocator);
    try collector.visit(root, 0);
    return collector.results.toOwnedSlice(allocator);
}

pub fn querySelector(root: *Frame, selector: []const u8, opts: QueryOptions, allocator: std.mem.Allocator) !?ElementHandle {
    try validate(opts);
    var first = opts;
    first.max_results = 1;
    const results = try querySelectorAll(root, selector, first, allocator);
    defer allocator.free(results);
    return if (results.len == 0) null else results[0];
}

pub fn querySelectorDeep(root: *Frame, selector: []const u8, opts: QueryOptions, allocator: std.mem.Allocator) !?ElementHandle {
    var deep_opts = opts;
    deep_opts.scope = .same_origin_frames;
    return querySelector(root, selector, deep_opts, allocator);
}

pub fn querySelectorAllDeep(root: *Frame, selector: []const u8, opts: QueryOptions, allocator: std.mem.Allocator) ![]ElementHandle {
    var deep_opts = opts;
    deep_opts.scope = .same_origin_frames;
    return querySelectorAll(root, selector, deep_opts, allocator);
}

fn findAccessibleFrame(root: *Frame, frame: *Frame, frame_id: u32, depth: u16, opts: QueryOptions) ?*Frame {
    if (!ready(frame)) return null;
    if (frame.frameId() == frame_id) return frame;
    if (opts.scope != .same_origin_frames or depth >= opts.max_depth) return null;
    var walker = TreeWalker.init(frame.document.asNode(), .{});
    while (walker.next()) |node| {
        const child = accessibleChild(root, frame, node) orelse continue;
        if (findAccessibleFrame(root, child, frame_id, depth + 1, opts)) |found| return found;
    }
    return null;
}

/// Resolve by walking only current live nodes. Never dereference a stale
/// pointer or a detached-node registry; navigation invalidates the handle.
pub fn resolveHandle(root: *Frame, handle: ElementHandle, opts: QueryOptions) !ResolvedElement {
    try validate(opts);
    if (!ready(root) or root.frameId() != handle.root_frame_id or
        root._loader_id != handle.root_loader_id or root.realmEpoch() != handle.root_epoch)
        return error.StaleElement;
    const frame = findAccessibleFrame(root, root, handle.frame_id, 0, opts) orelse return error.StaleElement;
    if (frame._loader_id != handle.loader_id or frame.realmEpoch() != handle.document_epoch)
        return error.StaleElement;
    var walker = TreeWalker.init(frame.document.asNode(), .{});
    while (walker.next()) |node| {
        if (node._selector_node_id != handle.node_id or node._selector_frame_id != handle.frame_id or
            node._selector_loader_id != handle.loader_id or !node.isConnected()) continue;
        if (node.ownerDocument(frame) != frame.document) continue;
        const element = node.is(Node.Element) orelse continue;
        return .{ .frame = frame, .element = element };
    }
    return error.StaleElement;
}

const testing = @import("../../../testing/testing.zig");

fn evalFixture(frame: *Frame, source: []const u8) !void {
    var scope: @import("../../js/js.zig").Local.Scope = undefined;
    frame.js.localScope(&scope);
    defer scope.deinit();
    try scope.local.eval(source, "selector-engine-regression");
}

test "SelectorEngine: same-origin nested document traversal and stale handles" {
    defer testing.reset();
    const frame = try testing.pageTest("hi.html", .{});
    defer frame._session.removePage();
    const allocator = std.testing.allocator;
    const deep = QueryOptions{ .scope = .same_origin_frames };

    try evalFixture(frame,
        \\const topMatch = document.createElement('p');
        \\topMatch.className = 'query-fixture';
        \\topMatch.id = 'query-root';
        \\document.body.appendChild(topMatch);
        \\const outer = document.createElement('iframe');
        \\outer.id = 'query-outer';
        \\outer.srcdoc = '<p id="query-child" class="query-fixture">child</p>';
        \\document.body.appendChild(outer);
    );
    var runner = try frame._session.runner(.{});
    try runner.waitForScript("!!document.getElementById('query-outer').contentDocument?.getElementById('query-child')", 2000);
    try evalFixture(frame,
        \\const childDoc = document.getElementById('query-outer').contentDocument;
        \\const nested = childDoc.createElement('iframe');
        \\nested.id = 'query-nested';
        \\nested.srcdoc = '<p id="query-leaf" class="query-fixture">leaf</p>';
        \\childDoc.body.appendChild(nested);
        \\const blocked = document.createElement('iframe');
        \\blocked.id = 'query-blocked';
        \\blocked.setAttribute('sandbox','');
        \\blocked.srcdoc = '<p id="query-private" class="query-fixture">private</p>';
        \\document.body.appendChild(blocked);
    );
    try runner.waitForScript("!!document.getElementById('query-outer').contentDocument?.getElementById('query-nested')?.contentDocument?.getElementById('query-leaf')", 2000);
    try runner.waitForScript("document.getElementById('query-blocked').contentDocument === null", 2000);

    try std.testing.expect((try querySelector(frame, "#query-leaf", .{}, allocator)) == null);
    try std.testing.expect((try querySelectorDeep(frame, "#query-private", .{}, allocator)) == null);
    try std.testing.expect((try querySelectorDeep(frame, "#query-leaf", .{ .max_depth = 1 }, allocator)) == null);

    const matches = try querySelectorAllDeep(frame, ".query-fixture, p.query-fixture", .{}, allocator);
    defer allocator.free(matches);
    try std.testing.expectEqual(@as(usize, 3), matches.len);
    const ids = [_][]const u8{ "query-root", "query-child", "query-leaf" };
    for (matches, ids) |handle, expected| {
        const resolved = try resolveHandle(frame, handle, deep);
        try std.testing.expectEqualStrings(expected, resolved.element.getAttributeSafe(comptime .wrap("id")) orelse "");
    }
    const limited = try querySelectorAllDeep(frame, ".query-fixture", .{ .max_results = 2 }, allocator);
    defer allocator.free(limited);
    try std.testing.expectEqual(@as(usize, 2), limited.len);
    const leaf = (try querySelectorDeep(frame, "#query-leaf", .{}, allocator)) orelse return error.MissingLeaf;
    try std.testing.expectEqual(matches[2], leaf);
    try std.testing.expectError(error.StaleElement, resolveHandle(frame, leaf, .{}));

    // Removing a live node must invalidate the handle without dereferencing
    // a previously stored DOM pointer.
    try evalFixture(frame,
        \\document.getElementById('query-outer').contentDocument
        \\  .getElementById('query-nested').contentDocument
        \\  .getElementById('query-leaf').remove();
    );
    try std.testing.expectError(error.StaleElement, resolveHandle(frame, leaf, deep));

    // Re-navigation replaces the document and invalidates prior handles.
    try evalFixture(frame,
        \\document.getElementById('query-outer').srcdoc = '<p id="query-replacement">replacement</p>';
    );
    try runner.waitForScript("!!document.getElementById('query-outer').contentDocument?.getElementById('query-replacement')", 2000);
    try std.testing.expectError(error.StaleElement, resolveHandle(frame, matches[1], deep));
    try std.testing.expect((try querySelectorDeep(frame, "#query-replacement", .{}, allocator)) != null);
}
