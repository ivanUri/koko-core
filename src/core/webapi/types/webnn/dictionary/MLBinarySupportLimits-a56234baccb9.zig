// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webnn.idl:80
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MLBinarySupportLimits",
    .name = "MLBinarySupportLimits",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webnn.idl",
    .source_line = 80,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MLBinarySupportLimits/dictionary-member/a/0e3dbc755665847361bf4210", .name = "a", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"a\",\"static\":false,\"special\":[],\"type\":\"MLTensorLimits\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/MLTensorLimits", .kind = .dictionary, .native_kind = .dictionary, .idl = "MLTensorLimits", .name = "MLTensorLimits", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 81, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLBinarySupportLimits/dictionary-member/b/cff0473201ee7c5392cc1975", .name = "b", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"b\",\"static\":false,\"special\":[],\"type\":\"MLTensorLimits\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/MLTensorLimits", .kind = .dictionary, .native_kind = .dictionary, .idl = "MLTensorLimits", .name = "MLTensorLimits", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 82, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLBinarySupportLimits/dictionary-member/output/256a0d24d332bc483a96456b", .name = "output", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"output\",\"static\":false,\"special\":[],\"type\":\"MLTensorLimits\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/MLTensorLimits", .kind = .dictionary, .native_kind = .dictionary, .idl = "MLTensorLimits", .name = "MLTensorLimits", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 83, .structural_status = .integrated }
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
