// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: presentation-api.idl:87
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PresentationReceiver",
    .name = "PresentationReceiver",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "presentation-api.idl",
    .source_line = 87,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "PresentationReceiver/attribute/connectionList/ffb4ebc43764bf9c48d5d4f4", .name = "connectionList", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"connectionList\",\"static\":false,\"special\":[],\"type\":\"Promise<PresentationConnectionList>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/PresentationConnectionList", .kind = .interface, .native_kind = .reference, .idl = "PresentationConnectionList", .name = "PresentationConnectionList", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "presentation-api.idl", .source_line = 88, .structural_status = .integrated }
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
