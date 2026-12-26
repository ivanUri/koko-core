//! Zig embedder module. Host owns process I/O, App, Browser and Session.
//! Do not add protocol or CLI exports here. Native dependencies are supplied
//! by build.zig using the same pinned build profile as the regular runtime.
pub const contracts = @import("engine/contracts.zig");
pub const v8_adapter_contracts = @import("engine/v8_adapter_contracts.zig");
pub const Runtime = @import("public/Runtime.zig").Runtime;
pub const Page = @import("public/Frame.zig").Frame;
pub const App = @import("runtime/App.zig");
pub const Config = @import("runtime/Config.zig");
pub const Browser = @import("core/browser/Browser.zig");
pub const Session = @import("core/browser/Session.zig");
pub const Notification = @import("runtime/Notification.zig");
pub const io = @import("support/io.zig");
pub const RealmState = @import("core/platform/RealmState.zig");
pub const EmulationState = @import("core/platform/EmulationState.zig");
pub const build_config = @import("build_config");
