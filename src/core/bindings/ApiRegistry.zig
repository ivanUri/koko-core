// Canonical Web API context registry. Preserve order: V8 class IDs and
// snapshot templates depend on the registration sequence.

fn flattenTypes(comptime Types: []const type) [countFlattenedTypes(Types)]type {
    @setEvalBranchQuota(10_000);
    var index: usize = 0;
    var flat: [countFlattenedTypes(Types)]type = undefined;
    for (Types) |T| {
        if (@hasDecl(T, "registerTypes")) {
            for (T.registerTypes()) |TT| {
                flat[index] = TT.JsApi;
                index += 1;
            }
        } else {
            flat[index] = T.JsApi;
            index += 1;
        }
    }
    return flat;
}

fn countFlattenedTypes(comptime Types: []const type) usize {
    @setEvalBranchQuota(10_000);
    var c: usize = 0;
    for (Types) |T| {
        c += if (@hasDecl(T, "registerTypes")) T.registerTypes().len else 1;
    }
    return c;
}

// API registration is split into two explicit layers:
//   1. webapi/catalog.zig: ordered, semantic runtime implementations;
//   2. webapi/modules/webref.zig: WebRef-shaped fallback surfaces.
// Only this registry flattens them into the runtime class table.
const Handwritten = @import("../webapi/catalog.zig");
const GeneratedStubs = @import("../webapi/modules/webref.zig");

// APIs for Page/Window contexts. Handwritten entries stay first so existing
// V8 class IDs and snapshot template indices remain stable. Generated entries
// are appended as a separate projection of the same Web API catalog.
pub const PageJsApis = flattenTypes(Handwritten.PageTypes) ++ flattenTypes(&.{GeneratedStubs});

// APIs available on Worker context globals (constructors like URL, Headers, etc.)
// This is a subset of PageJsApis plus WorkerGlobalScope.
pub const WorkerJsApis = flattenTypes(Handwritten.WorkerTypes);

// Master list of ALL JS APIs across all contexts.
// Used by Env (class IDs, templates), and by snapshots that need the shared
// worker surface. Registration order is owned by webapi/catalog.zig.
pub const SharedWorkerJsApis = flattenTypes(Handwritten.SharedWorkerTypes);

pub const JsApis = PageJsApis ++ [_]type{
    @import("../webapi/modules/base/DedicatedWorkerGlobalScope.zig").JsApi,
    @import("../webapi/modules/base/SharedWorkerGlobalScope.zig").JsApi,
    @import("../webapi/modules/base/WorkerGlobalScope.zig").JsApi,
    @import("../webapi/modules/base/WorkerLocation.zig").JsApi,
    @import("../webapi/modules/base/WorkerNavigator.zig").JsApi,
};
