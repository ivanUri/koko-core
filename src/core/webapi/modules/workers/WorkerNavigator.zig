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

const js = @import("../../../js/js.zig");
const NavigatorState = @import("../html/NavigatorState.zig");
const NavigatorUAData = @import("../html/NavigatorUAData.zig");
const Permissions = @import("../permissions/Permissions.zig");
const StorageManager = @import("../storage/StorageManager.zig");
const Page = @import("../../../browser/Page.zig");
const navigator_extras = @import("../html/navigator_extras.zig");

/// WorkerNavigator is the worker-context counterpart of Navigator. The HTML
/// spec defines it as a distinct interface that exposes only the subset of
/// Navigator that makes sense in a worker (no plugins, no media, no battery,
/// no protocol handlers, etc).
///
/// https://html.spec.whatwg.org/multipage/workers.html#workernavigator
///
/// The fields exposed here are the ones probed by fingerprinting libraries
/// (creepjs, fingerprintjs, etc), which compare them against the matching
/// `window.navigator` values to detect spoofing. They MUST agree with
/// `Navigator` so the cross-scope comparison passes.
const WorkerNavigator = @This();

_pad: bool = false,
_ua_data: NavigatorUAData = .{},
_permissions: Permissions = .{},
_locks: navigator_extras.LockManager = .{},
_storage: StorageManager = .{},
_gpu: navigator_extras.GPU = .{},

pub const init: WorkerNavigator = .{};

pub fn getUserAgent(_: *const WorkerNavigator, page: *Page) []const u8 {
    return page.navigatorState().userAgent();
}

pub fn getLanguages(_: *const WorkerNavigator, page: *Page) []const []const u8 {
    return page.navigatorState().languages();
}

pub fn getLanguage(_: *const WorkerNavigator, page: *Page) []const u8 {
    return page.navigatorState().language();
}

pub fn getPlatform(_: *const WorkerNavigator, page: *Page) []const u8 {
    return page.navigatorState().platform();
}

pub fn getAppName(_: *const WorkerNavigator, _: *Page) []const u8 {
    return "Netscape";
}

pub fn getAppCodeName(_: *const WorkerNavigator, _: *Page) []const u8 {
    return "Mozilla";
}

pub fn getAppVersion(_: *const WorkerNavigator, page: *Page) []const u8 {
    return page.navigatorState().appVersion();
}

pub fn getHardwareConcurrency(_: *const WorkerNavigator, page: *Page) u32 {
    return page.navigatorState().hardwareConcurrency();
}

pub fn getUserAgentData(self: *WorkerNavigator, page: *Page) ?*NavigatorUAData {
    if (!page.navigatorState().userAgentDataEnabled(
        page.loadedProfile().persona.features.user_agent_data,
    )) return null;
    return &self._ua_data;
}

pub fn getOnLine(_: *const WorkerNavigator, page: *Page) bool {
    return page.frame.isOnline();
}

pub fn getProduct(_: *const WorkerNavigator, _: *Page) []const u8 {
    return "Gecko";
}

pub fn getProductSub(_: *const WorkerNavigator, page: *Page) []const u8 {
    return page.navigatorState().productSub();
}

pub fn getDoNotTrack(_: *const WorkerNavigator, _: *Page) ?[]const u8 {
    return null;
}

pub fn getDeviceMemory(_: *const WorkerNavigator, page: *Page) f64 {
    return page.navigatorState().deviceMemory();
}

pub fn getMaxTouchPoints(_: *const WorkerNavigator, page: *Page) u32 {
    return page.navigatorState().maxTouchPoints();
}

pub fn getVendor(_: *const WorkerNavigator, page: *Page) []const u8 {
    return page.navigatorState().vendor();
}

pub fn getGpu(self: *WorkerNavigator) *navigator_extras.GPU {
    return &self._gpu;
}

pub fn getLocks(self: *WorkerNavigator) *navigator_extras.LockManager {
    return &self._locks;
}

pub fn getPermissions(self: *WorkerNavigator) *Permissions {
    return &self._permissions;
}

pub fn getStorage(self: *WorkerNavigator) *StorageManager {
    return &self._storage;
}

pub fn getPdfViewerEnabled(_: *const WorkerNavigator, page: *Page) bool {
    return page.navigatorState().pdfViewerEnabled();
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(WorkerNavigator);

    pub const Meta = struct {
        pub const name = "WorkerNavigator";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const userAgent = bridge.accessor(WorkerNavigator.getUserAgent, null, .{});
    pub const appName = bridge.accessor(WorkerNavigator.getAppName, null, .{});
    pub const appCodeName = bridge.accessor(WorkerNavigator.getAppCodeName, null, .{});
    pub const appVersion = bridge.accessor(WorkerNavigator.getAppVersion, null, .{});
    pub const platform = bridge.accessor(WorkerNavigator.getPlatform, null, .{});
    pub const language = bridge.accessor(WorkerNavigator.getLanguage, null, .{});
    pub const languages = bridge.accessor(WorkerNavigator.getLanguages, null, .{});
    pub const onLine = bridge.accessor(WorkerNavigator.getOnLine, null, .{});
    pub const hardwareConcurrency = bridge.accessor(WorkerNavigator.getHardwareConcurrency, null, .{});
    pub const deviceMemory = bridge.accessor(WorkerNavigator.getDeviceMemory, null, .{});
    pub const maxTouchPoints = bridge.accessor(WorkerNavigator.getMaxTouchPoints, null, .{});
    pub const vendor = bridge.accessor(WorkerNavigator.getVendor, null, .{});
    pub const product = bridge.accessor(WorkerNavigator.getProduct, null, .{});
    pub const productSub = bridge.accessor(WorkerNavigator.getProductSub, null, .{});
    pub const doNotTrack = bridge.accessor(WorkerNavigator.getDoNotTrack, null, .{});
    pub const userAgentData = bridge.accessor(WorkerNavigator.getUserAgentData, null, .{ .null_as_undefined = true });
    pub const gpu = bridge.accessor(WorkerNavigator.getGpu, null, .{});
    pub const cookieEnabled = bridge.attribute(true, .{});
    pub const pdfViewerEnabled = bridge.accessor(WorkerNavigator.getPdfViewerEnabled, null, .{});
    pub const permissions = bridge.accessor(WorkerNavigator.getPermissions, null, .{});
    pub const locks = bridge.accessor(WorkerNavigator.getLocks, null, .{});
    pub const storage = bridge.accessor(WorkerNavigator.getStorage, null, .{});
};

test "WorkerNavigator does not expose window-only webdriver" {
    // NavigatorAutomationInformation is included by Navigator, not by
    // WorkerNavigator. An own `webdriver` member in a worker is therefore an
    // observable interface-shape mismatch even when its value is false.
    try std.testing.expect(!@hasDecl(JsApi, "webdriver"));
}
