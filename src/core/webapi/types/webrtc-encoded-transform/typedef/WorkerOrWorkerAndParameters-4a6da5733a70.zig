// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-encoded-transform.idl:162
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/WorkerOrWorkerAndParameters",
    .name = "WorkerOrWorkerAndParameters",
    .kind = .typedef,
    .specification = "WEBRTC",
    .source_file = "webrtc-encoded-transform.idl",
    .source_line = 162,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/d289cf99dc3d25635603c208", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/Worker", .kind = .interface, .native_kind = .reference, .idl = "Worker", .name = "Worker", .nullable = false }, .{ .id = "webref/dictionary/WorkerAndParameters", .kind = .dictionary, .native_kind = .dictionary, .idl = "WorkerAndParameters", .name = "WorkerAndParameters", .nullable = false } } },
    .values = &.{},
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .typedef,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
