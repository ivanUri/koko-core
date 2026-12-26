//! Host-independent Web Engine contracts.
//!
//! These contracts use opaque handles and value types so the engine seam does
//! not import V8, protocols, CLI code, or network adapters.

const std = @import("std");

pub const RealmId = u64;
pub const DocumentId = u64;
pub const TaskId = u64;
pub const ObjectId = u64;

pub const LifecycleState = enum {
    created,
    initializing,
    active,
    draining,
    destroyed,
};

pub const RuntimeContext = struct {
    realm_id: RealmId,
    document_id: ?DocumentId = null,
    lifecycle: LifecycleState = .created,
};

pub const ObjectIdentity = struct {
    realm_id: RealmId,
    object_id: ObjectId,
    generation: u64,
};

pub const OwnershipKind = enum {
    realm,
    document,
    host,
    borrowed,
};

pub const MemoryOwnership = struct {
    owner: OwnershipKind,
    generation: u64,
    release: *const fn (*anyopaque, ObjectIdentity) void,
    userdata: *anyopaque,
};

pub const DocumentLifecycle = struct {
    userdata: *anyopaque,
    begin_navigation: *const fn (*anyopaque, RealmId, []const u8) anyerror!DocumentId,
    commit: *const fn (*anyopaque, RealmId, DocumentId) anyerror!void,
    abort: *const fn (*anyopaque, RealmId, DocumentId) void,
    destroy: *const fn (*anyopaque, RealmId, DocumentId) void,
};

pub const DomLifecycle = struct {
    userdata: *anyopaque,
    mutation: *const fn (*anyopaque, RealmId, DocumentId) void,
    invalidate_style: *const fn (*anyopaque, RealmId, DocumentId) void,
    invalidate_layout: *const fn (*anyopaque, RealmId, DocumentId) void,
};

pub const JsException = struct {
    name: []const u8,
    message: []const u8,
    stack: ?[]const u8 = null,
};

pub const JsRuntimeAdapter = struct {
    userdata: *anyopaque,
    create_context: *const fn (*anyopaque, RuntimeContext) anyerror!void,
    destroy_context: *const fn (*anyopaque, RealmId) void,
    execute: *const fn (*anyopaque, RealmId, []const u8, []const u8) anyerror![]const u8,
    queue_microtask: *const fn (*anyopaque, RealmId, *const fn (*anyopaque) void, *anyopaque) anyerror!void,
    collect_garbage: *const fn (*anyopaque, RealmId) void,
};

pub const PromiseBridge = struct {
    userdata: *anyopaque,
    resolve: *const fn (*anyopaque, RealmId, ObjectId, []const u8) anyerror!void,
    reject: *const fn (*anyopaque, RealmId, ObjectId, JsException) anyerror!void,
};

pub const BindingRegistry = struct {
    userdata: *anyopaque,
    install: *const fn (*anyopaque, RuntimeContext, []const u8) anyerror!void,
    lookup: *const fn (*anyopaque, RuntimeContext, []const u8) ?ObjectIdentity,
};

pub const WorkerContext = struct {
    runtime: RuntimeContext,
    kind: enum { dedicated, shared, service, worklet },
    owner_realm: RealmId,
};

pub const Header = struct {
    name: []const u8,
    value: []const u8,
};

pub const NetworkRequest = struct {
    method: []const u8,
    url: []const u8,
    headers: []const Header = &.{},
    body: ?[]const u8 = null,
};

pub const NetworkResponse = struct {
    status: u16,
    headers: []const Header = &.{},
    body: []const u8 = &.{},
};

pub const NetworkHost = struct {
    userdata: *anyopaque,
    fetch: *const fn (*anyopaque, RealmId, NetworkRequest) anyerror!NetworkResponse,
    cancel: *const fn (*anyopaque, TaskId) void,
};

pub const StorageKey = struct {
    origin: []const u8,
    bucket: []const u8,
    key: []const u8,
};

pub const StorageHost = struct {
    userdata: *anyopaque,
    read: *const fn (*anyopaque, RealmId, StorageKey) anyerror!?[]const u8,
    write: *const fn (*anyopaque, RealmId, StorageKey, []const u8) anyerror!void,
    remove: *const fn (*anyopaque, RealmId, StorageKey) anyerror!void,
};

pub const TaskQueue = struct {
    userdata: *anyopaque,
    enqueue_task: *const fn (*anyopaque, RealmId, TaskId, *const fn (*anyopaque) void, *anyopaque) anyerror!void,
    enqueue_microtask: *const fn (*anyopaque, RealmId, *const fn (*anyopaque) void, *anyopaque) anyerror!void,
    cancel: *const fn (*anyopaque, TaskId) void,
};

pub const RenderingHost = struct {
    userdata: *anyopaque,
    request_layout: *const fn (*anyopaque, RealmId, DocumentId) anyerror!void,
    layout_ready: *const fn (*anyopaque, RealmId, DocumentId) bool,
    invalidate: *const fn (*anyopaque, RealmId, DocumentId) void,
};

pub const HostCapabilities = struct {
    network: ?NetworkHost = null,
    storage: ?StorageHost = null,
    rendering: ?RenderingHost = null,
    tasks: ?TaskQueue = null,
};

pub const Engine = struct {
    allocator: std.mem.Allocator,
    js: JsRuntimeAdapter,
    host: HostCapabilities,
    document: ?DocumentLifecycle = null,
    dom: ?DomLifecycle = null,
    promises: ?PromiseBridge = null,
    bindings: ?BindingRegistry = null,

    pub fn createContext(self: *const Engine, context: RuntimeContext) !void {
        try self.js.create_context(self.js.userdata, context);
    }

    pub fn destroyContext(self: *const Engine, realm_id: RealmId) void {
        self.js.destroy_context(self.js.userdata, realm_id);
    }
};

// Named seams used by the standalone Web Engine. These aliases keep the
// contract vocabulary explicit without duplicating ownership or introducing a
// dependency on Browser, protocol, CLI or V8 implementation types.
pub const WebEngine = Engine;
pub const ExecutionContext = RuntimeContext;
pub const RealmContext = RuntimeContext;
pub const HostContext = HostCapabilities;
pub const DocumentContext = DocumentLifecycle;
pub const EventLoop = TaskQueue;
pub const TaskScheduler = TaskQueue;
pub const NetworkProvider = NetworkHost;
pub const StorageProvider = StorageHost;

pub const EngineConfig = struct {
    max_realms: usize = 1,
    enable_workers: bool = true,
    enable_rendering: bool = true,
};

pub const EngineLifecycle = struct {
    userdata: *anyopaque,
    initialize: *const fn (*anyopaque, EngineConfig) anyerror!void,
    drain: *const fn (*anyopaque) anyerror!void,
    deinit: *const fn (*anyopaque) void,
};

pub const MicrotaskScheduler = struct {
    userdata: *anyopaque,
    enqueue: *const fn (*anyopaque, RealmId, *const fn (*anyopaque) void, *anyopaque) anyerror!void,
    checkpoint: *const fn (*anyopaque, RealmId) anyerror!void,
};

pub const PromiseRuntime = struct {
    userdata: *anyopaque,
    create: *const fn (*anyopaque, RealmId) anyerror!ObjectId,
    resolve: *const fn (*anyopaque, RealmId, ObjectId, []const u8) anyerror!void,
    reject: *const fn (*anyopaque, RealmId, ObjectId, JsException) anyerror!void,
};

pub const ExceptionRuntime = struct {
    userdata: *anyopaque,
    throw: *const fn (*anyopaque, RealmId, JsException) anyerror!void,
    pending: *const fn (*anyopaque, RealmId) ?JsException,
    clear: *const fn (*anyopaque, RealmId) void,
};

pub const GarbageCollection = struct {
    userdata: *anyopaque,
    collect: *const fn (*anyopaque, RealmId) void,
    retain: *const fn (*anyopaque, ObjectIdentity) anyerror!void,
    release: *const fn (*anyopaque, ObjectIdentity) void,
};

pub const ResourceLoader = struct {
    userdata: *anyopaque,
    load: *const fn (*anyopaque, RealmId, []const u8) anyerror!NetworkResponse,
    cancel: *const fn (*anyopaque, TaskId) void,
};

pub const LayoutContext = struct {
    userdata: *anyopaque,
    request: *const fn (*anyopaque, RealmId, DocumentId) anyerror!void,
    flush: *const fn (*anyopaque, RealmId, DocumentId) anyerror!void,
};

pub const RenderingContext = RenderingHost;

pub const SecurityContext = struct {
    userdata: *anyopaque,
    origin: *const fn (*anyopaque, RealmId) []const u8,
    is_secure: *const fn (*anyopaque, RealmId) bool,
    can_access: *const fn (*anyopaque, RealmId, RealmId) bool,
};

pub const PlatformServices = struct {
    network: ?NetworkProvider = null,
    storage: ?StorageProvider = null,
    resources: ?ResourceLoader = null,
    rendering: ?RenderingContext = null,
    layout: ?LayoutContext = null,
    security: ?SecurityContext = null,
};
