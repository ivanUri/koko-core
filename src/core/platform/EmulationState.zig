const std = @import("std");
const WindowProfile = @import("../profile/types.zig").WindowProfile;

pub const DeviceMetrics = struct {
    width: u32,
    height: u32,
    device_scale_factor: f64,
    mobile: bool,
};

pub const Geolocation = struct {
    latitude: f64,
    longitude: f64,
    accuracy: f64,
};

/// Per browser context host emulation overrides. Protocol adapters write this state.
pub const State = struct {
    device_metrics: ?DeviceMetrics = null,
    touch_enabled: bool = false,
    max_touch_points: u32 = 0,
    focus_emulation_enabled: bool = false,
    emulated_media: ?[]const u8 = null,
    /// Overrides `prefers-color-scheme` when set.
    prefers_dark: ?bool = null,
    /// Network requests fail and `navigator.onLine` is false.
    offline: bool = false,
    timezone_id: ?[]const u8 = null,
    locale: ?[]const u8 = null,
    accept_language: ?[]const u8 = null,
    languages: ?[]const []const u8 = null,
    platform: ?[]const u8 = null,
    user_agent: ?[]const u8 = null,
    geolocation: ?Geolocation = null,
    granted_permissions: std.StringHashMapUnmanaged(void) = .{},

    pub fn windowProfile(self: *const State, base: WindowProfile) WindowProfile {
        const dm = self.device_metrics orelse return base;
        const chrome_h: u32 = if (dm.mobile) 0 else 85;
        return .{
            .inner_width = dm.width,
            .inner_height = dm.height,
            .outer_width = dm.width,
            .outer_height = dm.height + chrome_h,
        };
    }

    pub fn devicePixelRatio(self: *const State, base: f64) f64 {
        return if (self.device_metrics) |dm| dm.device_scale_factor else base;
    }

    pub fn effectiveTimezone(self: *const State, base: []const u8) []const u8 {
        return self.timezone_id orelse base;
    }

    pub fn effectiveLocale(self: *const State, base: []const u8) []const u8 {
        return self.locale orelse base;
    }

    pub fn effectiveMaxTouchPoints(self: *const State, base: u32) u32 {
        if (self.touch_enabled) return @max(self.max_touch_points, 1);
        return base;
    }

    pub fn isPermissionGranted(self: *const State, name: []const u8) bool {
        return self.granted_permissions.contains(name);
    }

    /// Update the viewport override and report whether its observable values
    /// changed.  Callers use this to invalidate already-computed document
    /// layout without dirtying a frame when CDP repeats the same override.
    pub fn setDeviceMetrics(self: *State, dm: DeviceMetrics) bool {
        if (self.device_metrics) |current| {
            if (std.meta.eql(current, dm)) return false;
        }
        self.device_metrics = dm;
        return true;
    }

    /// Clear the viewport override and report whether there was an override
    /// to invalidate.  This keeps repeated clears cheap and idempotent.
    pub fn clearDeviceMetrics(self: *State) bool {
        if (self.device_metrics == null) return false;
        self.device_metrics = null;
        return true;
    }

    pub fn dupString(_: *State, arena: std.mem.Allocator, value: []const u8) ![]const u8 {
        return try arena.dupe(u8, value);
    }

    /// Parse the CDP Accept-Language preference list into the values exposed
    /// by navigator.languages. Quality weights belong to HTTP only.
    pub fn setAcceptLanguages(self: *State, arena: std.mem.Allocator, value: []const u8) !void {
        self.accept_language = try arena.dupe(u8, value);
        var count: usize = 0;
        var count_it = std.mem.splitScalar(u8, value, ',');
        while (count_it.next()) |raw| {
            if (std.mem.trim(u8, raw, " \t").len != 0) count += 1;
        }

        const parsed = try arena.alloc([]const u8, count);
        var index: usize = 0;
        var it = std.mem.splitScalar(u8, self.accept_language.?, ',');
        while (it.next()) |raw| {
            const item = std.mem.trim(u8, raw, " \t");
            if (item.len == 0) continue;
            const semi = std.mem.indexOfScalar(u8, item, ';') orelse item.len;
            const language = std.mem.trim(u8, item[0..semi], " \t");
            if (language.len == 0) continue;
            parsed[index] = language;
            index += 1;
        }
        self.languages = parsed[0..index];
    }

    pub fn grantPermission(self: *State, arena: std.mem.Allocator, name: []const u8) !void {
        const owned = try arena.dupe(u8, name);
        try self.granted_permissions.put(arena, owned, {});
    }

    pub fn resetPermissions(self: *State, allocator: std.mem.Allocator) void {
        self.granted_permissions.deinit(allocator);
        self.granted_permissions = .{};
    }

    pub fn deinit(self: *State, allocator: std.mem.Allocator) void {
        self.granted_permissions.deinit(allocator);
    }
};
