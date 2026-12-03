//! Compatibility exports; implementation lives in src/core/bindings/ApiRegistry.zig.
const Impl = @import("../bindings/ApiRegistry.zig");

pub const PageJsApis = Impl.PageJsApis;
pub const WorkerJsApis = Impl.WorkerJsApis;
pub const SharedWorkerJsApis = Impl.SharedWorkerJsApis;
pub const JsApis = Impl.JsApis;
