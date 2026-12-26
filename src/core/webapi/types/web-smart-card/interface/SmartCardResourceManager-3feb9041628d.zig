// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-smart-card.idl:17
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SmartCardResourceManager",
    .name = "SmartCardResourceManager",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "web-smart-card.idl",
    .source_line = 17,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "DedicatedWorker", "SharedWorker", "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "SmartCardResourceManager/operation/establishContext/136d764a26675b0846253943", .name = "establishContext", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"establishContext\",\"static\":false,\"special\":[],\"type\":\"Promise<SmartCardContext>\",\"returnType\":\"Promise<SmartCardContext>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/SmartCardContext", .kind = .interface, .native_kind = .reference, .idl = "SmartCardContext", .name = "SmartCardContext", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/SmartCardContext", .kind = .interface, .native_kind = .reference, .idl = "SmartCardContext", .name = "SmartCardContext", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "web-smart-card.idl", .source_line = 18, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
