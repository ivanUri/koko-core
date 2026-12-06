const std = @import("std");

/// Runtime behavior mode stored in fingerprint.json.
pub const Mode = enum {
    /// Koko's embedded identity; captured browser baselines are not replayed.
    koko,
    /// Legacy captured profile mode. Kept for existing fingerprint bundles.
    native,
    /// Explicit profile-backed mode for browser captures.
    profile,
    /// Legacy antidetect mode with its additional compatibility overrides.
    antidetect,

    pub fn parse(raw: []const u8) ?Mode {
        if (std.mem.eql(u8, raw, "koko")) return .koko;
        if (std.mem.eql(u8, raw, "native")) return .native;
        if (std.mem.eql(u8, raw, "profile")) return .profile;
        if (std.mem.eql(u8, raw, "antidetect")) return .antidetect;
        return null;
    }

    pub fn usesCapturedProfile(self: Mode) bool {
        return self == .profile or self == .native or self == .antidetect;
    }

    pub fn usesAntidetectOverrides(self: Mode) bool {
        return self == .antidetect;
    }
};

pub const Surface = enum {
    canvas,
    webgl_identity,
    webgl_read_pixels,
    audio,
    fonts,
    text_metrics,
    window_keys,
    navigator_keys,
    html_element_keys,
    css_keys,
    maths,
    client_rects,
    svg,
    speech_voices,
};

pub const Provider = enum {
    /// Return a value captured from the selected browser profile.
    profile_baseline,
    /// Use the native Koko implementation.
    native,
    /// Use the lightweight compatibility implementation.
    lightweight,
    /// The runtime has no usable provider for this surface.
    unsupported,
};

pub const Availability = struct {
    canvas: bool = false,
    webgl_identity: bool = false,
    webgl_read_pixels: bool = false,
    audio: bool = false,
    fonts: bool = false,
    text_metrics: bool = false,
    window_keys: bool = false,
    navigator_keys: bool = false,
    html_element_keys: bool = false,
    css_keys: bool = false,
    maths: bool = false,
    client_rects: bool = false,
    svg: bool = false,
    speech_voices: bool = false,

    fn has(self: Availability, surface: Surface) bool {
        return switch (surface) {
            .canvas => self.canvas,
            .webgl_identity => self.webgl_identity,
            .webgl_read_pixels => self.webgl_read_pixels,
            .audio => self.audio,
            .fonts => self.fonts,
            .text_metrics => self.text_metrics,
            .window_keys => self.window_keys,
            .navigator_keys => self.navigator_keys,
            .html_element_keys => self.html_element_keys,
            .css_keys => self.css_keys,
            .maths => self.maths,
            .client_rects => self.client_rects,
            .svg => self.svg,
            .speech_voices => self.speech_voices,
        };
    }
};

pub const Report = struct {
    profile_baseline: u8 = 0,
    native: u8 = 0,
    lightweight: u8 = 0,
    unsupported: u8 = 0,
};

pub const Engine = struct {
    mode: Mode = .koko,
    available: Availability = .{},

    pub fn init(mode: Mode, available: Availability) Engine {
        return .{ .mode = mode, .available = available };
    }

    pub fn provider(self: *const Engine, surface: Surface) Provider {
        if (self.mode.usesCapturedProfile() and self.available.has(surface)) {
            return .profile_baseline;
        }
        return fallbackProvider(surface);
    }

    pub fn report(self: *const Engine) Report {
        const surfaces = [_]Surface{
            .canvas,       .webgl_identity, .webgl_read_pixels, .audio,             .fonts,
            .text_metrics, .window_keys,    .navigator_keys,    .html_element_keys, .css_keys,
            .maths,        .client_rects,   .svg,               .speech_voices,
        };
        var out: Report = .{};
        for (surfaces) |surface| {
            switch (self.provider(surface)) {
                .profile_baseline => out.profile_baseline += 1,
                .native => out.native += 1,
                .lightweight => out.lightweight += 1,
                .unsupported => out.unsupported += 1,
            }
        }
        return out;
    }
};

fn fallbackProvider(surface: Surface) Provider {
    return switch (surface) {
        .canvas,
        .webgl_identity,
        .fonts,
        .text_metrics,
        .window_keys,
        .navigator_keys,
        .html_element_keys,
        .css_keys,
        .maths,
        .client_rects,
        .svg,
        => .native,
        .webgl_read_pixels, .audio => .lightweight,
        .speech_voices => .unsupported,
    };
}

test "ProfileEngine: profile modes use captured data but Koko mode does not" {
    try std.testing.expect(Mode.profile.usesCapturedProfile());
    try std.testing.expect(Mode.native.usesCapturedProfile());
    try std.testing.expect(Mode.antidetect.usesCapturedProfile());
    try std.testing.expect(!Mode.koko.usesCapturedProfile());
    try std.testing.expect(Mode.antidetect.usesAntidetectOverrides());
    try std.testing.expect(!Mode.profile.usesAntidetectOverrides());
    try std.testing.expectEqual(Mode.profile, Mode.parse("profile").?);
    try std.testing.expectEqual(Mode.native, Mode.parse("native").?);
}

test "ProfileEngine: baseline wins and missing data falls back by surface" {
    var engine = Engine.init(.profile, .{
        .canvas = true,
        .webgl_identity = true,
        .audio = true,
    });
    try std.testing.expectEqual(Provider.profile_baseline, engine.provider(.canvas));
    try std.testing.expectEqual(Provider.profile_baseline, engine.provider(.webgl_identity));
    try std.testing.expectEqual(Provider.profile_baseline, engine.provider(.audio));
    try std.testing.expectEqual(Provider.lightweight, engine.provider(.webgl_read_pixels));
    try std.testing.expectEqual(Provider.native, engine.provider(.text_metrics));
    try std.testing.expectEqual(Provider.unsupported, engine.provider(.speech_voices));
    const summary = engine.report();
    try std.testing.expectEqual(@as(u8, 3), summary.profile_baseline);
    try std.testing.expectEqual(@as(u8, 9), summary.native);
    try std.testing.expectEqual(@as(u8, 1), summary.lightweight);
    try std.testing.expectEqual(@as(u8, 1), summary.unsupported);
}
