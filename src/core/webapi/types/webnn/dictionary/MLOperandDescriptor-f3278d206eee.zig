// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webnn.idl:114
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MLOperandDescriptor",
    .name = "MLOperandDescriptor",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webnn.idl",
    .source_line = 114,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MLOperandDescriptor/dictionary-member/dataType/550219362c092d96ff73feda", .name = "dataType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"dataType\",\"static\":false,\"special\":[],\"type\":\"MLOperandDataType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/MLOperandDataType", .kind = .enum, .native_kind = .enum, .idl = "MLOperandDataType", .name = "MLOperandDataType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 115, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLOperandDescriptor/dictionary-member/shape/763cf554fb3c61eeb47f3be0", .name = "shape", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"shape\",\"static\":false,\"special\":[],\"type\":\"sequence<[EnforceRange]unsigned long>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 116, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .dictionary,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
