const std = @import("std");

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

const FingerprintProfile = @import("../../../profile/types.zig");
const NavigatorUAData = @import("NavigatorUAData.zig");
const EmulationState = @import("../../../platform/EmulationState.zig");

const NavigatorState = @This();

profile: *const FingerprintProfile.IdentityProfile,
emulation: ?*const EmulationState.State = null,

pub fn userAgent(self: *const NavigatorState) []const u8 {
    if (self.emulation) |em| {
        if (em.user_agent) |override| return override;
    }
    return self.profile.user_agent_fallback;
}

pub fn userAgentDataEnabled(self: *const NavigatorState, profile_enabled: bool) bool {
    if (self.emulation) |em| {
        // CDP UA override without userAgentMetadata must not expose the base
        // persona's UA-CH identity beside the overridden legacy UA.
        if (em.user_agent != null) return false;
    }
    return profile_enabled;
}

pub fn appName(_: *const NavigatorState) []const u8 {
    return "Netscape";
}

pub fn appCodeName(_: *const NavigatorState) []const u8 {
    return "Mozilla";
}

pub fn appVersion(self: *const NavigatorState) []const u8 {
    return self.profile.app_version;
}

pub fn platform(self: *const NavigatorState) []const u8 {
    if (self.emulation) |em| {
        if (em.platform) |override| return override;
    }
    return self.profile.navigator_platform;
}

pub fn language(self: *const NavigatorState) []const u8 {
    if (self.emulation) |em| {
        if (em.locale) |locale| return locale;
        if (em.accept_language) |accept| {
            const comma = std.mem.indexOfScalar(u8, accept, ',') orelse accept.len;
            const semi = std.mem.indexOfScalar(u8, accept[0..comma], ';') orelse comma;
            if (semi > 0) return accept[0..semi];
        }
    }
    if (self.profile.languages.len == 0) return "en-US";
    return self.profile.languages[0];
}

pub fn languages(self: *const NavigatorState) []const []const u8 {
    if (self.emulation) |em| {
        if (em.locale) |locale| return &.{locale};
        if (em.languages) |languages_override| {
            if (languages_override.len != 0) return languages_override;
        }
    }
    return self.profile.languages;
}

pub fn timezone(self: *const NavigatorState) []const u8 {
    if (self.emulation) |em| return em.effectiveTimezone(self.profile.timezone);
    return self.profile.timezone;
}

pub fn onLine(_: *const NavigatorState) bool {
    return true;
}

pub fn hardwareConcurrency(self: *const NavigatorState) u32 {
    return self.profile.hardware_concurrency;
}

pub fn deviceMemory(self: *const NavigatorState) f64 {
    return self.profile.device_memory;
}

pub fn maxTouchPoints(self: *const NavigatorState) u32 {
    if (self.emulation) |em| return em.effectiveMaxTouchPoints(self.profile.max_touch_points);
    return self.profile.max_touch_points;
}

pub fn vendor(self: *const NavigatorState) []const u8 {
    return self.profile.vendor;
}

pub fn product(_: *const NavigatorState) []const u8 {
    return "Gecko";
}

/// Chrome/Safari/Opera report a fixed productSub (BotD product_sub detector).
pub fn productSub(_: *const NavigatorState) []const u8 {
    return "20030107";
}

/// Chrome reports empty vendorSub.
pub fn vendorSub(_: *const NavigatorState) []const u8 {
    return "";
}

pub fn webdriver(_: *const NavigatorState) bool {
    return false;
}

pub fn doNotTrack(_: *const NavigatorState) ?[]const u8 {
    return null;
}

pub fn globalPrivacyControl(self: *const NavigatorState) bool {
    return self.profile.global_privacy_control;
}

pub fn pdfViewerEnabled(self: *const NavigatorState) bool {
    return self.profile.pdf_viewer_enabled;
}

pub fn userAgentData(_: *const NavigatorState) NavigatorUAData {
    return .{};
}
