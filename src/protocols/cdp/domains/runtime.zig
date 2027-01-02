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
const builtin = @import("builtin");

const CDP = @import("../CDP.zig");
const js = @import("../../../core/js/js.zig");
const Notification = @import("../../../runtime/Notification.zig");
const io = @import("../../../support/io.zig");

pub fn processMessage(cmd: *CDP.Command) !void {
    const action = std.meta.stringToEnum(enum {
        enable,
        disable,
        runIfWaitingForDebugger,
        evaluate,
        awaitPromise,
        compileScript,
        runScript,
        discardConsoleEntries,
        globalLexicalScopeNames,
        queryObjects,
        setAsyncCallStackDepth,
        addBinding,
        removeBinding,
        callFunctionOn,
        releaseObject,
        releaseObjectGroup,
        getProperties,
    }, cmd.input.action) orelse return error.UnknownMethod;

    switch (action) {
        .runIfWaitingForDebugger => return cmd.sendResult(null, .{}),
        .enable => {
            const bc = cmd.browser_context orelse return error.BrowserContextNotLoaded;
            try bc.consoleEnable();
            return sendInspector(cmd, action);
        },
        .disable => {
            if (cmd.browser_context) |bc| bc.consoleDisable();
            return sendInspector(cmd, action);
        },
        else => return sendInspector(cmd, action),
    }
}

const RemoteValue = struct {
    type: []const u8,
    subtype: ?[]const u8 = null,
    className: ?[]const u8 = null,
    description: ?[]const u8 = null,
    objectId: ?[]const u8 = null,
    value: ?std.json.Value = null,
};

// https://chromedevtools.github.io/devtools-protocol/tot/Runtime/#event-consoleAPICalled
pub fn consoleAPICalled(bc: *CDP.BrowserContext, msg: *const Notification.ConsoleMessage) !void {
    var arena_instance = std.heap.ArenaAllocator.init(bc.cdp.allocator);
    defer arena_instance.deinit();
    const arena = arena_instance.allocator();

    const args = try arena.alloc(RemoteValue, msg.values.len);
    for (msg.values, args) |value, *arg| {
        arg.* = try remoteValue(arena, bc, msg.local, value);
    }

    try bc.cdp.sendEvent("Runtime.consoleAPICalled", .{
        .type = msg.kind,
        .args = args,
        .executionContextId = bc.inspector_session.inspector.getContextId(msg.local),
        .timestamp = @import("../../../support/datetime.zig").milliTimestamp(.clock),
    }, .{ .session_id = bc.session_id });
}

// Primitives travel by value; everything else stays a handle in the page.
fn remoteValue(
    arena: std.mem.Allocator,
    bc: *CDP.BrowserContext,
    local: *const js.Local,
    value: js.Value,
) !RemoteValue {
    if (value.isUndefined()) return .{ .type = "undefined" };
    if (value.isNull()) return .{ .type = "object", .subtype = "null", .value = .null };
    if (value.isString() != null) {
        return .{ .type = "string", .value = .{ .string = try value.toStringSliceWithAlloc(arena) } };
    }
    if (value.isBoolean()) return .{ .type = "boolean", .value = .{ .bool = value.toBool() } };
    if (value.isNumber()) {
        const number = try value.toF64();
        const text = try value.toStringSliceWithAlloc(arena);
        return .{
            .type = "number",
            .value = if (std.math.isFinite(number)) .{ .float = number } else null,
            .description = text,
        };
    }

    const remote = try bc.inspector_session.getRemoteObject(local, "console", value);
    defer remote.deinit();
    return .{
        .type = try remote.getType(arena),
        .subtype = try remote.getSubtype(arena),
        .className = try remote.getClassName(arena),
        .description = try remote.getDescription(arena),
        .objectId = try remote.getObjectId(arena),
    };
}

fn sendInspector(cmd: *CDP.Command, action: anytype) !void {
    // save script in file at debug mode
    if (builtin.optimize == .debug) {
        try logInspector(cmd, action);
    }

    const bc = cmd.browser_context orelse return error.BrowserContextNotLoaded;

    // the result to return is handled directly by the inspector.
    bc.callInspector(cmd.input.json);
}

fn logInspector(cmd: *CDP.Command, action: anytype) !void {
    const script = switch (action) {
        .evaluate => blk: {
            const params = (try cmd.params(struct {
                expression: []const u8,
                // contextId: ?u8 = null,
                // returnByValue: ?bool = null,
                // awaitPromise: ?bool = null,
                // userGesture: ?bool = null,
            })) orelse return error.InvalidParams;

            break :blk params.expression;
        },
        .callFunctionOn => blk: {
            const params = (try cmd.params(struct {
                functionDeclaration: []const u8,
                // objectId: ?[]const u8 = null,
                // executionContextId: ?u8 = null,
                // arguments: ?[]struct {
                //     value: ?[]const u8 = null,
                //     objectId: ?[]const u8 = null,
                // } = null,
                // returnByValue: ?bool = null,
                // awaitPromise: ?bool = null,
                // userGesture: ?bool = null,
            })) orelse return error.InvalidParams;

            break :blk params.functionDeclaration;
        },
        else => return,
    };
    const id = cmd.input.id orelse return error.RequiredId;
    const name = try std.fmt.allocPrint(cmd.arena, "id_{d}.js", .{id});

    const process_io = io.get();
    try std.Io.Dir.cwd().createDirPath(process_io, ".zig-cache/tmp");
    var dir = try std.Io.Dir.cwd().openDir(process_io, ".zig-cache/tmp", .{});
    defer dir.close(process_io);

    const f = try dir.createFile(process_io, name, .{});
    defer f.close(process_io);
    try f.writeStreamingAll(process_io, script);
}

test "cdp.Runtime: awaitPromise drives the network" {
    var ctx = try @import("../testing.zig").context();
    defer ctx.deinit();
    const bc = try ctx.loadBrowserContext(.{ .id = "BID-A", .session_id = "SID-X", .url = "mcp_actions.html" });
    _ = bc;

    try ctx.processMessage(.{
        .id = 7,
        .method = "Runtime.evaluate",
        .sessionId = "SID-X",
        .params = .{
            .expression = "fetch(location.href).then(r => r.status)",
            .awaitPromise = true,
            .returnByValue = true,
        },
    });
    try ctx.expectSentResult(.{ .result = .{ .type = "number", .value = 200 } }, .{ .id = 7, .session_id = "SID-X" });
}

test "cdp.Runtime: a script that never returns is terminated" {
    var ctx = try @import("../testing.zig").context();
    defer ctx.deinit();
    const bc = try ctx.loadBrowserContext(.{ .id = "BID-A", .session_id = "SID-X", .url = "mcp_actions.html" });
    const browser = bc.session.browser;
    browser.script_stall_limit_ms = 500;
    defer browser.script_stall_limit_ms = 30_000;

    try ctx.processMessage(.{ .id = 1, .method = "Runtime.evaluate", .sessionId = "SID-X", .params = .{
        .expression = "for (;;) {}",
    } });
    // A looping timer must not take a pending promise down with it.
    try ctx.processMessage(.{ .id = 2, .method = "Runtime.evaluate", .sessionId = "SID-X", .params = .{
        .expression = "new Promise(r => { setTimeout(() => { for (;;) {} }, 0); setTimeout(() => r(2), 20) })",
        .awaitPromise = true,
        .returnByValue = true,
    } });
    try ctx.expectSentResult(.{ .result = .{ .type = "number", .value = 2 } }, .{ .id = 2, .session_id = "SID-X" });

    try ctx.processMessage(.{ .id = 3, .method = "Runtime.evaluate", .sessionId = "SID-X", .params = .{
        .expression = "1 + 2",
        .returnByValue = true,
    } });
    try ctx.expectSentResult(.{ .result = .{ .type = "number", .value = 3 } }, .{ .id = 3, .session_id = "SID-X" });
}
