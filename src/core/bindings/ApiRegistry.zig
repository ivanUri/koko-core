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
//   2. webapi/generated/*.zig: WebRef-shaped fallback surfaces co-located by spec.
// Only this registry flattens them into the runtime class table.
const Handwritten = @import("../webapi/catalog.zig");
const GeneratedPage = @import("../webapi/generated/page.zig");
const GeneratedDedicatedWorker = @import("../webapi/generated/dedicated_worker.zig");
const GeneratedSharedWorker = @import("../webapi/generated/shared_worker.zig");
const GeneratedServiceWorker = @import("../webapi/generated/service_worker.zig");
const GeneratedWorklet = @import("../webapi/generated/worklet.zig");

// APIs for Page/Window contexts. Handwritten entries stay first so existing
// V8 class IDs and snapshot template indices remain stable. Generated entries
// are appended as a separate projection of the same Web API catalog.
pub const PageJsApis = flattenTypes(Handwritten.PageTypes) ++ flattenTypes(&.{GeneratedPage});

// APIs available on Worker context globals (constructors like URL, Headers, etc.)
// This is a subset of PageJsApis plus WorkerGlobalScope.
pub const WorkerJsApis = flattenTypes(Handwritten.WorkerTypes) ++ flattenTypes(&.{GeneratedDedicatedWorker});

// Master list of ALL JS APIs across all contexts.
// Used by Env (class IDs, templates), and by snapshots that need the shared
// worker surface. Registration order is owned by webapi/catalog.zig.
pub const SharedWorkerJsApis = flattenTypes(Handwritten.SharedWorkerTypes) ++ flattenTypes(&.{GeneratedSharedWorker});

// These exports document the complete WebRef exposure surface. They are not
// installed until a matching runtime global is available.
pub const ServiceWorkerJsApis = flattenTypes(&.{GeneratedServiceWorker});
pub const WorkletJsApis = flattenTypes(&.{GeneratedWorklet});

pub const JsApis = PageJsApis ++ [_]type{
    @import("../webapi/modules/workers/DedicatedWorkerGlobalScope.zig").JsApi,
    @import("../webapi/modules/workers/SharedWorkerGlobalScope.zig").JsApi,
    @import("../webapi/modules/workers/WorkerGlobalScope.zig").JsApi,
    @import("../webapi/modules/workers/WorkerLocation.zig").JsApi,
    @import("../webapi/modules/workers/WorkerNavigator.zig").JsApi,
    // Worker-only: not part of the Window surface.
    @import("../webapi/modules/fileapi/FileReaderSync.zig").JsApi,
};
