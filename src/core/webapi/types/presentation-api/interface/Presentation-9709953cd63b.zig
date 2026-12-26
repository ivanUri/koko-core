// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: presentation-api.idl:11
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/Presentation",
    .name = "Presentation",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "presentation-api.idl",
    .source_line = 11,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "Presentation/attribute/defaultRequest/27f69613499cf3a7264b5267", .name = "defaultRequest", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"defaultRequest\",\"static\":false,\"special\":[],\"type\":\"PresentationRequest?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/PresentationRequest", .kind = .interface, .native_kind = .reference, .idl = "PresentationRequest", .name = "PresentationRequest", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "presentation-api.idl", .source_line = 15, .structural_status = .integrated },
        structural.Member{ .id = "Presentation/attribute/receiver/63b80519715bc1dbf6781b99", .name = "receiver", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"receiver\",\"static\":false,\"special\":[],\"type\":\"PresentationReceiver?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/PresentationReceiver", .kind = .interface, .native_kind = .reference, .idl = "PresentationReceiver", .name = "PresentationReceiver", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "presentation-api.idl", .source_line = 19, .structural_status = .integrated }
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
