// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: dom.idl:492
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/NodeRange",
    .name = "NodeRange",
    .kind = .interface,
    .specification = "DOM",
    .source_file = "dom.idl",
    .source_line = 492,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "AbstractRange",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "NodeRange/attribute/endContainer/069304b4ab356ef994cdcb76", .name = "endContainer", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"endContainer\",\"static\":false,\"special\":[],\"type\":\"Node\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 494, .structural_status = .integrated },
        structural.Member{ .id = "NodeRange/attribute/startContainer/87be9d90f2a4496a9afa3443", .name = "startContainer", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"startContainer\",\"static\":false,\"special\":[],\"type\":\"Node\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 493, .structural_status = .integrated }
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
