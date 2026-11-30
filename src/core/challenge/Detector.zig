const std = @import("std");

pub const Provider = enum { recaptcha, cloudflare, hcaptcha, arkose, geetest, datadome, aws_waf, human, tencent };
pub const Source = enum { iframe, script, navigation };
const Rule = struct { provider: Provider, domain: []const u8 };
const rules = [_]Rule{
    .{ .provider = .recaptcha, .domain = "recaptcha.net" },
    .{ .provider = .cloudflare, .domain = "challenges.cloudflare.com" },
    .{ .provider = .hcaptcha, .domain = "hcaptcha.com" },
    .{ .provider = .arkose, .domain = "arkoselabs.com" },
    .{ .provider = .arkose, .domain = "funcaptcha.com" },
    .{ .provider = .geetest, .domain = "geetest.com" },
    .{ .provider = .datadome, .domain = "captcha-delivery.com" },
    .{ .provider = .aws_waf, .domain = "awswaf.com" },
    .{ .provider = .human, .domain = "perimeterx.net" },
    .{ .provider = .tencent, .domain = "captcha.qq.com" },
};
pub const Detector = struct {
    evidence: [9]u8 = @splat(0),
    google_interstitial_observed: bool = false,

    pub fn observe(self: *Detector, raw: []const u8, source: Source) void {
        const url = std.Uri.parse(raw) catch return;
        if (!std.ascii.eqlIgnoreCase(url.scheme, "https") and !std.ascii.eqlIgnoreCase(url.scheme, "http")) return;
        const host = switch (url.host orelse return) {
            .raw => |v| v,
            .percent_encoded => |v| v,
        };
        const bit: u8 = @as(u8, 1) << @as(u3, @intCast(@intFromEnum(source)));
        for (rules) |rule| {
            if (domainMatches(host, rule.domain)) self.evidence[@intFromEnum(rule.provider)] |= bit;
        }
        if (domainMatches(host, "google.com")) {
            const path = switch (url.path) {
                .raw => |v| v,
                .percent_encoded => |v| v,
            };
            if (source == .navigation and (std.mem.eql(u8, path, "/sorry") or std.mem.startsWith(u8, path, "/sorry/"))) self.google_interstitial_observed = true;
            if (std.mem.eql(u8, path, "/recaptcha") or std.mem.startsWith(u8, path, "/recaptcha/")) {
                self.evidence[@intFromEnum(Provider.recaptcha)] |= bit;
            }
        }
    }

    pub fn merge(self: *Detector, other: Detector) void {
        self.google_interstitial_observed = self.google_interstitial_observed or other.google_interstitial_observed;
        for (&self.evidence, other.evidence) |*dst, src| dst.* |= src;
    }
};

fn domainMatches(host: []const u8, domain: []const u8) bool {
    // A trailing root label is equivalent for DNS host matching. Keep the
    // comparison bounded and do not loosen the label boundary below.
    const normalized_host = if (host.len > 0 and host[host.len - 1] == '.') host[0 .. host.len - 1] else host;
    if (std.ascii.eqlIgnoreCase(normalized_host, domain)) return true;
    if (normalized_host.len <= domain.len) return false;
    const start = normalized_host.len - domain.len;
    return normalized_host[start - 1] == '.' and std.ascii.eqlIgnoreCase(normalized_host[start..], domain);
}

test "passive provider evidence is bounded and does not match lookalike hosts" {
    var detector: Detector = .{};
    detector.observe("https://hcaptcha.com.example.org/widget", .iframe);
    try std.testing.expectEqual(@as(u8, 0), detector.evidence[@intFromEnum(Provider.hcaptcha)]);
    detector.observe("https://newassets.hcaptcha.com/widget", .iframe);
    detector.observe("https://newassets.hcaptcha.com/script", .script);
    try std.testing.expectEqual(@as(u8, 3), detector.evidence[@intFromEnum(Provider.hcaptcha)]);
}

test "passive provider matching accepts canonical host spelling and exact recaptcha path" {
    var detector: Detector = .{};
    detector.observe("HTTPS://NEWASSETS.HCAPTCHA.COM./widget", .iframe);
    detector.observe("https://www.google.com/recaptcha", .script);
    try std.testing.expectEqual(@as(u8, 1), detector.evidence[@intFromEnum(Provider.hcaptcha)]);
    try std.testing.expectEqual(@as(u8, 2), detector.evidence[@intFromEnum(Provider.recaptcha)]);
}

test "passive detector ignores non-network URLs" {
    var detector: Detector = .{};
    detector.observe("javascript:https://hcaptcha.com/widget", .script);
    detector.observe("data:text/html,https://hcaptcha.com/widget", .iframe);
    try std.testing.expectEqual(@as(u8, 0), detector.evidence[@intFromEnum(Provider.hcaptcha)]);
}

test "Google interstitial is separate passive navigation evidence" {
    var detector: Detector = .{};
    detector.observe("https://google.com.example.org/sorry/index", .navigation);
    detector.observe("https://www.google.com/sorry/index", .script);
    try std.testing.expect(!detector.google_interstitial_observed);
    var child: Detector = .{};
    child.observe("https://www.google.com/sorry/index", .navigation);
    detector.merge(child);
    try std.testing.expect(detector.google_interstitial_observed);
    try std.testing.expectEqual(@as(u8, 0), detector.evidence[@intFromEnum(Provider.recaptcha)]);
}
