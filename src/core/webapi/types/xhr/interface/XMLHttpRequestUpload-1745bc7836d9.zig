// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: xhr.idl:19
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XMLHttpRequestUpload",
    .name = "XMLHttpRequestUpload",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "xhr.idl",
    .source_line = 19,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "DedicatedWorker", "SharedWorker", "Window" },
    .secure_context = false,
    .inheritance = "XMLHttpRequestEventTarget",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{},
    .owner = "src/core/webapi/modules/net/XMLHttpRequestUpload.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
