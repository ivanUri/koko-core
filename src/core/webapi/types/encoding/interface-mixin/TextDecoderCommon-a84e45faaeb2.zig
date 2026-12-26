// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: encoding.idl:6
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/TextDecoderCommon",
    .name = "TextDecoderCommon",
    .kind = .interface_mixin,
    .specification = "OTHER",
    .source_file = "encoding.idl",
    .source_line = 6,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "interface-mixin/TextDecoderCommon/attribute/encoding/d1e4110c52242e84a936d5ba", .name = "encoding", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"encoding\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "encoding.idl", .source_line = 7, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/TextDecoderCommon/attribute/fatal/21efe1a36f328718e39f398f", .name = "fatal", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"fatal\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "encoding.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/TextDecoderCommon/attribute/ignoreBOM/98bb5163594dea308d135a7a", .name = "ignoreBOM", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"ignoreBOM\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "encoding.idl", .source_line = 9, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface_mixin,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
