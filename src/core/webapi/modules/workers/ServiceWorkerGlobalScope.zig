// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as
// published by the Free Software Foundation, either version 3 of the
// License, or (at your option) any later version.

const js = @import("../../../js/js.zig");
const WorkerGlobalScope = @import("WorkerGlobalScope.zig");
const service_worker = @import("service_worker.zig");

const ServiceWorkerGlobalScope = @This();

/// Service workers reuse WorkerGlobalScope; this type names the global and
/// carries the members only a service worker realm has.
_proto: *WorkerGlobalScope,

pub const JsApi = struct {
    pub const bridge = js.Bridge(ServiceWorkerGlobalScope);

    pub const Meta = struct {
        pub const name = "ServiceWorkerGlobalScope";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    // Global object TAO is *WorkerGlobalScope; accessors must use that receiver type.
    const global = WorkerGlobalScope.JsApi.bridge;
    pub const self = global.accessor(WorkerGlobalScope.getSelf, null, .{});
    pub const globalThis = global.accessor(WorkerGlobalScope.getSelf, null, .{});
    pub const registration = global.accessor(service_worker.getRegistrationForScope, null, .{});
    pub const clients = global.accessor(service_worker.getClientsForScope, null, .{});
    pub const skipWaiting = global.function(service_worker.skipWaiting, .{});
    pub const oninstall = global.accessor(WorkerGlobalScope.getOnInstall, WorkerGlobalScope.setOnInstall, .{});
    pub const onactivate = global.accessor(WorkerGlobalScope.getOnActivate, WorkerGlobalScope.setOnActivate, .{});
    pub const onmessage = global.accessor(WorkerGlobalScope.getOnMessage, WorkerGlobalScope.setOnMessage, .{});
    pub const onerror = global.accessor(WorkerGlobalScope.getOnError, WorkerGlobalScope.setOnError, .{});
};
