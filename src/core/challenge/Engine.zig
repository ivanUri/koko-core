//! Passive access-state diagnostics. No page interaction, token handling,
//! network requests, or verification automation.
const std = @import("std");
const detection = @import("Detector.zig");

pub const Status = enum {
    unobserved,
    not_detected,
    provider_present,
    verification_likely,
    access_denied,
    rate_limited,
};

pub const Recommendation = enum {
    inspect,
    continue_if_authorized,
    manual_verification,
    stop,
    honor_rate_limit,
};

pub const Observation = struct {
    detector: detection.Detector = .{},
    document_status: ?u16 = null,
    document_interstitial: bool = false,
    navigation_started: bool = false,
    document_loaded: bool = false,
};

pub const ProviderEvidence = struct {
    provider: detection.Provider,
    iframe: bool,
    script: bool,
    navigation: bool,
};

pub const Report = struct {
    schemaVersion: u32 = 1,
    status: Status,
    recommendation: Recommendation,
    httpStatus: ?u16,
    documentLoaded: bool,
    googleInterstitialObserved: bool,
    documentInterstitialObserved: bool,
    providers: [9]ProviderEvidence,
    coverage: []const u8 = "passive_resource_and_document_response",
    blockingConfirmed: bool = false,
};

pub fn classify(observation: Observation) Report {
    var providers: [9]ProviderEvidence = undefined;
    var observed = false;
    const provider_info = @typeInfo(detection.Provider).@"enum";
    inline for (provider_info.field_values) |value| {
        const bits = observation.detector.evidence[value];
        providers[value] = .{
            .provider = @fromBackingInt(@intCast(value)),
            .iframe = (bits & 1) != 0,
            .script = (bits & 2) != 0,
            .navigation = (bits & 4) != 0,
        };
        observed = observed or bits != 0;
    }
    const status: Status = if (observation.document_status == 429)
        .rate_limited
    else if (observation.document_interstitial)
        .verification_likely
    else if (observation.document_status == 401 or observation.document_status == 403)
        .access_denied
    else if (observed or observation.detector.google_interstitial_observed)
        .provider_present
    else if (!observation.navigation_started or !observation.document_loaded)
        .unobserved
    else
        .not_detected;
    return .{
        .status = status,
        .recommendation = switch (status) {
            .unobserved => .inspect,
            .not_detected, .provider_present => .continue_if_authorized,
            .verification_likely => .manual_verification,
            .access_denied => .stop,
            .rate_limited => .honor_rate_limit,
        },
        .httpStatus = observation.document_status,
        .documentLoaded = observation.document_loaded,
        .googleInterstitialObserved = observation.detector.google_interstitial_observed,
        .documentInterstitialObserved = observation.document_interstitial,
        .providers = providers,
    };
}

test "challenge report distinguishes unknown from completed observations" {
    try std.testing.expectEqual(Status.unobserved, classify(.{}).status);
    try std.testing.expectEqual(Status.not_detected, classify(.{
        .navigation_started = true,
        .document_loaded = true,
    }).status);
}

test "challenge provider presence does not confirm blocking" {
    var observation: Observation = .{ .navigation_started = true, .document_loaded = true, .document_status = 200 };
    observation.detector.observe("https://hcaptcha.com/widget", .iframe);
    const report = classify(observation);
    try std.testing.expectEqual(Status.provider_present, report.status);
    try std.testing.expect(report.providers[@backingInt(detection.Provider.hcaptcha)].iframe);
    try std.testing.expect(!report.blockingConfirmed);
}

test "document denial and rate limiting take precedence over widget presence" {
    var observation: Observation = .{ .document_status = 403 };
    observation.detector.observe("https://hcaptcha.com/widget", .iframe);
    try std.testing.expectEqual(Status.access_denied, classify(observation).status);
    observation.document_status = 429;
    try std.testing.expectEqual(Status.rate_limited, classify(observation).status);
    try std.testing.expectEqual(Recommendation.honor_rate_limit, classify(observation).recommendation);
}

test "child interstitial does not imply a blocked top level document" {
    var observation: Observation = .{ .navigation_started = true, .document_loaded = true, .document_status = 200 };
    observation.detector.observe("https://www.google.com/sorry/index", .navigation);
    try std.testing.expectEqual(Status.provider_present, classify(observation).status);
    observation.document_interstitial = true;
    try std.testing.expectEqual(Status.verification_likely, classify(observation).status);
    try std.testing.expectEqual(Recommendation.manual_verification, classify(observation).recommendation);
}
