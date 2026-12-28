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

// webapi/catalog.zig owns the ordered runtime implementations; only this
// registry flattens them into the runtime class table. An interface Koko does
// not implement is absent from the global object, so feature detection sees it.
const Catalog = @import("../webapi/catalog.zig");

// APIs for Page/Window contexts.
pub const PageJsApis = flattenTypes(Catalog.PageTypes);

// APIs available on Worker context globals (constructors like URL, Headers, etc.)
// This is a subset of PageJsApis plus WorkerGlobalScope.
pub const WorkerJsApis = flattenTypes(Catalog.WorkerTypes);

// Master list of ALL JS APIs across all contexts.
// Used by Env (class IDs, templates), and by snapshots that need the shared
// worker surface. Registration order is owned by webapi/catalog.zig.
pub const SharedWorkerJsApis = flattenTypes(Catalog.SharedWorkerTypes);

pub const JsApis = PageJsApis ++ [_]type{
    @import("../webapi/modules/workers/DedicatedWorkerGlobalScope.zig").JsApi,
    @import("../webapi/modules/workers/SharedWorkerGlobalScope.zig").JsApi,
    @import("../webapi/modules/workers/WorkerGlobalScope.zig").JsApi,
    @import("../webapi/modules/workers/WorkerLocation.zig").JsApi,
    @import("../webapi/modules/workers/WorkerNavigator.zig").JsApi,
    // Worker-only: not part of the Window surface.
    @import("../webapi/modules/fileapi/FileReaderSync.zig").JsApi,
};
