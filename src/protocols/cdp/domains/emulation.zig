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

const CDP = @import("../CDP.zig");
const Config = @import("../../../runtime/Config.zig");
const EmulationState = @import("../EmulationState.zig");

const log = @import("../../../support/log.zig");

pub fn processMessage(cmd: *CDP.Command) !void {
    const action = std.meta.stringToEnum(enum {
        setEmulatedMedia,
        setFocusEmulationEnabled,
        setDeviceMetricsOverride,
        setCPUThrottlingRate,
        setTouchEmulationEnabled,
        setUserAgentOverride,
        setTimezoneOverride,
        setLocaleOverride,
        setGeolocationOverride,
        setNavigatorOverrides,
        clearDeviceMetricsOverride,
        clearGeolocationOverride,
        setIdleOverride,
        clearIdleOverride,
        setDefaultBackgroundColorOverride,
        setEmulatedOSTextScale,
        setEmulatedVisionDeficiency,
        setScriptExecutionDisabled,
    }, cmd.input.action) orelse return error.UnknownMethod;

    switch (action) {
        .setEmulatedMedia => return setEmulatedMedia(cmd),
        .setFocusEmulationEnabled => return setFocusEmulationEnabled(cmd),
        .setDeviceMetricsOverride => return setDeviceMetricsOverride(cmd),
        .setCPUThrottlingRate => return setCPUThrottlingRate(cmd),
        .setTouchEmulationEnabled => return setTouchEmulationEnabled(cmd),
        .setUserAgentOverride => return setUserAgentOverride(cmd),
        .setTimezoneOverride => return setTimezoneOverride(cmd),
        .setLocaleOverride => return setLocaleOverride(cmd),
        .setGeolocationOverride => return setGeolocationOverride(cmd),
        .setNavigatorOverrides => return setNavigatorOverrides(cmd),
        .clearDeviceMetricsOverride => return clearDeviceMetricsOverride(cmd),
        .clearGeolocationOverride => return clearGeolocationOverride(cmd),
        .setIdleOverride => return setIdleOverride(cmd),
        .clearIdleOverride => return clearIdleOverride(cmd),
        .setDefaultBackgroundColorOverride => return setDefaultBackgroundColorOverride(cmd),
        .setEmulatedOSTextScale => return setEmulatedOSTextScale(cmd),
        .setEmulatedVisionDeficiency => return setEmulatedVisionDeficiency(cmd),
        .setScriptExecutionDisabled => return setScriptExecutionDisabled(cmd),
    }
}

fn browserContext(cmd: *CDP.Command) !*CDP.BrowserContext {
    return cmd.browser_context orelse error.BrowserContextNotLoaded;
}

fn invalidateViewportLayout(bc: *CDP.BrowserContext) void {
    if (bc.session.currentPage()) |page| {
        page.frame.invalidateViewport();
    }
    if (bc.session.pendingPage()) |page| {
        page.frame.invalidateViewport();
    }
}

fn setEmulatedMedia(cmd: *CDP.Command) !void {
    const params = (try cmd.params(struct {
        media: ?[]const u8 = null,
        features: ?[]const struct { name: []const u8, value: []const u8 } = null,
    })) orelse return error.InvalidParams;

    const bc = try browserContext(cmd);
    if (params.media) |media| {
        bc.emulation.emulated_media = try bc.emulation.dupString(bc.arena, media);
    } else {
        bc.emulation.emulated_media = null;
    }

    // Each call replaces the feature overrides; an empty value clears one.
    var prefers_dark: ?bool = null;
    for (params.features orelse &.{}) |feature| {
        if (!std.mem.eql(u8, feature.name, "prefers-color-scheme")) continue;
        if (std.mem.eql(u8, feature.value, "dark")) prefers_dark = true;
        if (std.mem.eql(u8, feature.value, "light")) prefers_dark = false;
    }
    if (bc.emulation.prefers_dark != prefers_dark) {
        bc.emulation.prefers_dark = prefers_dark;
        invalidateViewportLayout(bc);
    }
    return cmd.sendResult(null, .{});
}

fn setFocusEmulationEnabled(cmd: *CDP.Command) !void {
    const params = (try cmd.params(struct {
        enabled: bool,
    })) orelse return error.InvalidParams;

    const bc = try browserContext(cmd);
    bc.emulation.focus_emulation_enabled = params.enabled;
    return cmd.sendResult(null, .{});
}

fn setDeviceMetricsOverride(cmd: *CDP.Command) !void {
    const params = (try cmd.params(struct {
        width: i32,
        height: i32,
        deviceScaleFactor: f64,
        mobile: bool,
    })) orelse return error.InvalidParams;

    const bc = try browserContext(cmd);

    // Chrome: width=0 height=0 deviceScaleFactor=0 mobile=false clears override.
    if (params.width == 0 and params.height == 0 and params.deviceScaleFactor == 0 and !params.mobile) {
        if (bc.emulation.clearDeviceMetrics()) {
            invalidateViewportLayout(bc);
        }
        return cmd.sendResult(null, .{});
    }

    if (params.width <= 0 or params.height <= 0) return error.InvalidParams;

    const changed = bc.emulation.setDeviceMetrics(.{
        .width = @intCast(params.width),
        .height = @intCast(params.height),
        .device_scale_factor = if (params.deviceScaleFactor > 0) params.deviceScaleFactor else 1.0,
        .mobile = params.mobile,
    });
    if (changed) invalidateViewportLayout(bc);
    return cmd.sendResult(null, .{});
}

fn setCPUThrottlingRate(cmd: *CDP.Command) !void {
    const params = (try cmd.params(struct {
        rate: f64,
    })) orelse return error.InvalidParams;

    if (!std.math.isFinite(params.rate) or params.rate < 1) return error.InvalidParams;
    _ = try browserContext(cmd);

    // Koko has no scheduler/clock producer for CPU slowdown yet. A rate of
    // 1 is the existing runtime behavior and therefore needs no state change;
    // every other rate must remain explicitly unsupported until it can affect
    // script and task execution timings.
    if (params.rate != 1) return error.NotImplemented;
    return cmd.sendResult(null, .{});
}

fn clearDeviceMetricsOverride(cmd: *CDP.Command) !void {
    const bc = try browserContext(cmd);
    if (bc.emulation.clearDeviceMetrics()) {
        invalidateViewportLayout(bc);
    }
    return cmd.sendResult(null, .{});
}

fn setTouchEmulationEnabled(cmd: *CDP.Command) !void {
    const params = (try cmd.params(struct {
        enabled: bool,
        maxTouchPoints: ?u32 = null,
    })) orelse return error.InvalidParams;

    const bc = try browserContext(cmd);
    bc.emulation.touch_enabled = params.enabled;
    bc.emulation.max_touch_points = params.maxTouchPoints orelse if (params.enabled) 1 else 0;
    return cmd.sendResult(null, .{});
}

fn setTimezoneOverride(cmd: *CDP.Command) !void {
    const params = (try cmd.params(struct {
        timezoneId: []const u8,
    })) orelse return error.InvalidParams;

    const bc = try browserContext(cmd);
    bc.emulation.timezone_id = try bc.emulation.dupString(bc.arena, params.timezoneId);
    applyProcessTimezone(params.timezoneId);
    return cmd.sendResult(null, .{});
}

extern fn setenv(name: [*:0]const u8, value: [*:0]const u8, override: c_int) c_int;

fn applyProcessTimezone(timezone_id: []const u8) void {
    if (timezone_id.len == 0 or timezone_id.len >= 96) return;
    var buf: [96:0]u8 = undefined;
    @memcpy(buf[0..timezone_id.len], timezone_id);
    buf[timezone_id.len] = 0;
    _ = setenv("TZ", &buf, 1);
}

fn setLocaleOverride(cmd: *CDP.Command) !void {
    const params = (try cmd.params(struct {
        locale: []const u8,
    })) orelse return error.InvalidParams;

    const bc = try browserContext(cmd);
    bc.emulation.locale = try bc.emulation.dupString(bc.arena, params.locale);
    return cmd.sendResult(null, .{});
}

fn setGeolocationOverride(cmd: *CDP.Command) !void {
    const params = (try cmd.params(struct {
        latitude: f64,
        longitude: f64,
        accuracy: f64 = 1,
    })) orelse return error.InvalidParams;

    const bc = try browserContext(cmd);
    bc.emulation.geolocation = .{
        .latitude = params.latitude,
        .longitude = params.longitude,
        .accuracy = params.accuracy,
    };
    return cmd.sendResult(null, .{});
}

fn clearGeolocationOverride(cmd: *CDP.Command) !void {
    const bc = try browserContext(cmd);
    bc.emulation.geolocation = null;
    return cmd.sendResult(null, .{});
}

fn setIdleOverride(cmd: *CDP.Command) !void {
    const params = (try cmd.params(struct {
        isUserActive: bool,
        isScreenUnlocked: bool,
    })) orelse return error.InvalidParams;
    _ = params;
    log.warn(.not_implemented, "Emulation.setIdleOverride", .{ .info = "idle state has no runtime producer" });
    return cmd.sendResult(null, .{});
}

fn clearIdleOverride(cmd: *CDP.Command) !void {
    log.warn(.not_implemented, "Emulation.clearIdleOverride", .{ .info = "idle state has no runtime producer" });
    return cmd.sendResult(null, .{});
}

fn setDefaultBackgroundColorOverride(cmd: *CDP.Command) !void {
    const Params = struct {
        color: ?struct {
            r: u8,
            g: u8,
            b: u8,
            a: f64,
        } = null,
    };
    const params = (try cmd.params(Params)) orelse Params{};
    _ = params;
    log.warn(.not_implemented, "Emulation.setDefaultBackgroundColorOverride", .{ .info = "painting has no background override producer" });
    return cmd.sendResult(null, .{});
}

fn setEmulatedOSTextScale(cmd: *CDP.Command) !void {
    const params = (try cmd.params(struct {
        scale: f64,
    })) orelse return error.InvalidParams;
    if (!std.math.isFinite(params.scale) or params.scale < 0) return error.InvalidParams;
    log.warn(.not_implemented, "Emulation.setEmulatedOSTextScale", .{ .info = "text shaping has no OS scale producer" });
    return cmd.sendResult(null, .{});
}

fn setEmulatedVisionDeficiency(cmd: *CDP.Command) !void {
    const params = (try cmd.params(struct {
        type: enum {
            none,
            blurredVision,
            reducedContrast,
            achromatopsia,
            deuteranopia,
            protanopia,
            tritanopia,
        },
    })) orelse return error.InvalidParams;
    _ = params;
    log.warn(.not_implemented, "Emulation.setEmulatedVisionDeficiency", .{ .info = "rendering has no vision deficiency producer" });
    return cmd.sendResult(null, .{});
}

fn setScriptExecutionDisabled(cmd: *CDP.Command) !void {
    const params = (try cmd.params(struct {
        value: bool,
    })) orelse return error.InvalidParams;
    _ = params;
    log.warn(.not_implemented, "Emulation.setScriptExecutionDisabled", .{ .info = "script scheduler has no execution-disable producer" });
    return cmd.sendResult(null, .{});
}

fn setNavigatorOverrides(cmd: *CDP.Command) !void {
    const params = (try cmd.params(struct {
        platform: ?[]const u8 = null,
    })) orelse return error.InvalidParams;

    const bc = try browserContext(cmd);
    if (params.platform) |platform| {
        bc.emulation.platform = try bc.emulation.dupString(bc.arena, platform);
    }
    return cmd.sendResult(null, .{});
}

// Emulation.setUserAgentOverride is also called by Network.setUserAgentOverride
pub fn setUserAgentOverride(cmd: *CDP.Command) !void {
    const params = (try cmd.params(struct {
        userAgent: []const u8,
        acceptLanguage: ?[]const u8 = null,
        platform: ?[]const u8 = null,
    })) orelse return error.InvalidParams;

    const bc = cmd.browser_context orelse return error.BrowserContextNotLoaded;

    const ua = params.userAgent;
    const allow_mozilla = cmd.cdp.browser.app.config.profile.allowsMozillaUserAgent();
    Config.validateUserAgent(ua, allow_mozilla) catch |err| switch (err) {
        error.NonPrintable => return cmd.sendError(-32602, "User agent contains non-printable characters", .{}),
        error.Reserved => {
            log.warn(.not_implemented, "Emulation.setUserAgentOverride", .{ .param = "userAgent", .value = ua, .info = "User agent must not contain Mozilla" });
            return cmd.sendResult(null, .{});
        },
    };

    const http_client = &cmd.cdp.browser.http_client;
    try http_client.setIdentityOverride(ua, params.acceptLanguage);
    bc.emulation.user_agent = try bc.emulation.dupString(bc.arena, ua);
    if (params.acceptLanguage) |value| {
        try bc.emulation.setAcceptLanguages(bc.arena, value);
    } else {
        bc.emulation.accept_language = null;
        bc.emulation.languages = null;
    }
    if (params.platform) |value| {
        bc.emulation.platform = try bc.emulation.dupString(bc.arena, value);
    } else {
        bc.emulation.platform = null;
    }
    bc.user_agent_changed = true;

    return cmd.sendResult(null, .{});
}

const testing = @import("../testing.zig");

test "cdp.Emulation: setDeviceMetricsOverride updates layout" {
    var ctx = try testing.context();
    defer ctx.deinit();
    _ = try ctx.loadBrowserContext(.{ .id = "BID-DM1", .url = "mcp_actions.html" });

    try ctx.processMessage(.{
        .id = 1,
        .method = "Emulation.setDeviceMetricsOverride",
        .params = .{
            .width = 1024,
            .height = 768,
            .deviceScaleFactor = 2,
            .mobile = false,
        },
    });
    try ctx.expectSentResult(null, .{ .id = 1 });

    const bc = ctx.cdp().browser_context.?;
    const frame = bc.session.currentFrame().?;
    try testing.expect(frame.flushLayout());
    try testing.expect(!frame._layout_dirty);
    const previous_layout_generation = frame._layout_engine.generation;

    // The geometry read above establishes a clean cached layout. A changed
    // viewport must make the next geometry read flush with the new profile.
    try ctx.processMessage(.{
        .id = 2,
        .method = "Emulation.setDeviceMetricsOverride",
        .params = .{
            .width = 800,
            .height = 600,
            .deviceScaleFactor = 1,
            .mobile = false,
        },
    });
    try ctx.expectSentResult(null, .{ .id = 2 });

    try testing.expectEqual(@as(u32, 800), frame.windowProfile().inner_width);
    try testing.expectEqual(@as(u32, 600), frame.windowProfile().inner_height);
    try testing.expectEqual(@as(f64, 1), frame.devicePixelRatio());
    try testing.expect(frame._layout_dirty);
    try testing.expect(frame._layout_engine.generation != previous_layout_generation);

    _ = frame.document.getDocumentElement().?.getBoundingClientRect(frame);
    _ = frame.document.getDocumentElement().?.getBoundingClientRect(frame);
    try testing.expect(!frame._layout_dirty);

    // Repeating the same override must not invalidate a clean layout again.
    const clean_layout_generation = frame._layout_engine.generation;
    try ctx.processMessage(.{
        .id = 3,
        .method = "Emulation.setDeviceMetricsOverride",
        .params = .{
            .width = 800,
            .height = 600,
            .deviceScaleFactor = 1,
            .mobile = false,
        },
    });
    try ctx.expectSentResult(null, .{ .id = 3 });
    try testing.expect(!frame._layout_dirty);
    try testing.expectEqual(clean_layout_generation, frame._layout_engine.generation);
}

test "cdp.Emulation: setUserAgentOverride with valid user agent" {
    var ctx = try testing.context();
    defer ctx.deinit();
    _ = try ctx.loadBrowserContext(.{ .id = "BID-UA1" });

    try ctx.processMessage(.{
        .id = 1,
        .method = "Emulation.setUserAgentOverride",
        .params = .{ .userAgent = "CustomBot/1.0" },
    });

    try ctx.expectSentResult(null, .{ .id = 1 });
}

test "cdp.Emulation: setUserAgentOverride ignores mozilla" {
    const filter: testing.LogFilter = .init(&.{.not_implemented});
    defer filter.deinit();

    var ctx = try testing.context();
    defer ctx.deinit();
    _ = try ctx.loadBrowserContext(.{ .id = "BID-UA2" });

    try ctx.processMessage(.{
        .id = 2,
        .method = "Emulation.setUserAgentOverride",
        .params = .{ .userAgent = "Mozilla/5.0 (Windows NT 10.0)" },
    });

    try ctx.expectSentResult(null, .{});
    try testing.expectEqual(false, ctx.cdp().browser_context.?.user_agent_changed);
}

test "cdp.Emulation: setUserAgentOverride ignores mozilla case insensitive" {
    const filter: testing.LogFilter = .init(&.{.not_implemented});
    defer filter.deinit();

    var ctx = try testing.context();
    defer ctx.deinit();
    _ = try ctx.loadBrowserContext(.{ .id = "BID-UA3" });

    try ctx.processMessage(.{
        .id = 3,
        .method = "Emulation.setUserAgentOverride",
        .params = .{ .userAgent = "MOZILLA/5.0 test" },
    });

    try ctx.expectSentResult(null, .{});
    try testing.expectEqual(false, ctx.cdp().browser_context.?.user_agent_changed);
}

test "cdp.Emulation: setUserAgentOverride rejects non-printable characters" {
    const filter: testing.LogFilter = .init(&.{.not_implemented});
    defer filter.deinit();

    var ctx = try testing.context();
    defer ctx.deinit();
    _ = try ctx.loadBrowserContext(.{ .id = "BID-UA4" });

    try ctx.processMessage(.{
        .id = 4,
        .method = "Emulation.setUserAgentOverride",
        .params = .{ .userAgent = "Bot/1.0\x01hidden" },
    });

    try ctx.expectSentError(-32602, "User agent contains non-printable characters", .{ .id = 4 });
}

test "cdp.Emulation: setUserAgentOverride with optional params" {
    var ctx = try testing.context();
    defer ctx.deinit();
    _ = try ctx.loadBrowserContext(.{ .id = "BID-UA5" });

    try ctx.processMessage(.{
        .id = 5,
        .method = "Emulation.setUserAgentOverride",
        .params = .{
            .userAgent = "CustomBot/2.0",
            .acceptLanguage = "en-US",
            .platform = "Linux",
        },
    });

    try ctx.expectSentResult(null, .{ .id = 5 });

    const bc = ctx.cdp().browser_context.?;
    const http_client = &ctx.cdp().browser.http_client;
    try testing.expectEqualSlices(u8, "CustomBot/2.0", http_client.getUserAgent());
    try testing.expectEqualSlices(u8, "Sec-Ch-Ua:", http_client.getSecChUaHeader());
    try testing.expectEqualSlices(u8, "Accept-Language: en-US", http_client.getAcceptLanguageHeader());
    try testing.expectEqualSlices(u8, "CustomBot/2.0", bc.emulation.user_agent.?);
    try testing.expectEqualSlices(u8, "Linux", bc.emulation.platform.?);
    try testing.expectEqual(@as(usize, 1), bc.emulation.languages.?.len);
    try testing.expectEqualSlices(u8, "en-US", bc.emulation.languages.?[0]);
}

test "cdp.Emulation: Accept-Language overlay parses weights without changing HTTP value" {
    var ctx = try testing.context();
    defer ctx.deinit();
    _ = try ctx.loadBrowserContext(.{ .id = "BID-UA-LANG" });

    try ctx.processMessage(.{
        .id = 51,
        .method = "Emulation.setUserAgentOverride",
        .params = .{
            .userAgent = "CustomBot/2.0",
            .acceptLanguage = "fr-FR, fr;q=0.9, en;q=0.7",
        },
    });
    try ctx.expectSentResult(null, .{ .id = 51 });

    const languages = ctx.cdp().browser_context.?.emulation.languages.?;
    try testing.expectEqual(@as(usize, 3), languages.len);
    try testing.expectEqualSlices(u8, "fr-FR", languages[0]);
    try testing.expectEqualSlices(u8, "fr", languages[1]);
    try testing.expectEqualSlices(u8, "en", languages[2]);
    try testing.expectEqualSlices(
        u8,
        "Accept-Language: fr-FR, fr;q=0.9, en;q=0.7",
        ctx.cdp().browser.http_client.getAcceptLanguageHeader(),
    );
}

test "cdp.Emulation: setUserAgentOverride can be called multiple times" {
    var ctx = try testing.context();
    defer ctx.deinit();
    _ = try ctx.loadBrowserContext(.{ .id = "BID-UA6" });

    try ctx.processMessage(.{
        .id = 6,
        .method = "Emulation.setUserAgentOverride",
        .params = .{ .userAgent = "FirstBot/1.0" },
    });

    try ctx.expectSentResult(null, .{ .id = 6 });

    try ctx.processMessage(.{
        .id = 7,
        .method = "Emulation.setUserAgentOverride",
        .params = .{ .userAgent = "SecondBot/2.0" },
    });

    try ctx.expectSentResult(null, .{ .id = 7 });
}

test "cdp.Emulation: prefers-color-scheme and offline reach the page" {
    var ctx = try @import("../testing.zig").context();
    defer ctx.deinit();
    _ = try ctx.loadBrowserContext(.{ .id = "BID-A", .session_id = "SID-X", .url = "mcp_actions.html" });

    const probe = "fetch(location.href).then(() => 'loaded', () => 'failed')" ++
        ".then(r => [r, navigator.onLine, matchMedia('(prefers-color-scheme: dark)').matches].join())";
    const evaluate = .{
        .expression = probe,
        .awaitPromise = true,
        .returnByValue = true,
    };

    try ctx.processMessage(.{ .id = 1, .method = "Emulation.setEmulatedMedia", .sessionId = "SID-X", .params = .{
        .features = .{.{ .name = "prefers-color-scheme", .value = "dark" }},
    } });
    try ctx.processMessage(.{ .id = 2, .method = "Network.emulateNetworkConditions", .sessionId = "SID-X", .params = .{
        .offline = true,
        .latency = 0,
        .downloadThroughput = -1,
        .uploadThroughput = -1,
    } });
    try ctx.processMessage(.{ .id = 3, .method = "Runtime.evaluate", .sessionId = "SID-X", .params = evaluate });
    try ctx.expectSentResult(.{ .result = .{ .type = "string", .value = "failed,false,true" } }, .{ .id = 3, .session_id = "SID-X" });

    try ctx.processMessage(.{ .id = 4, .method = "Network.emulateNetworkConditions", .sessionId = "SID-X", .params = .{
        .offline = false,
        .latency = 0,
        .downloadThroughput = -1,
        .uploadThroughput = -1,
    } });
    try ctx.processMessage(.{ .id = 5, .method = "Emulation.setEmulatedMedia", .sessionId = "SID-X", .params = .{
        .features = .{.{ .name = "prefers-color-scheme", .value = "" }},
    } });
    try ctx.processMessage(.{ .id = 6, .method = "Runtime.evaluate", .sessionId = "SID-X", .params = evaluate });
    try ctx.expectSentResult(.{ .result = .{ .type = "string", .value = "loaded,true,false" } }, .{ .id = 6, .session_id = "SID-X" });
}
