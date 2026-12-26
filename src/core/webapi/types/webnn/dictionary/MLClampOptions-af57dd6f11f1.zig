// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webnn.idl:223
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MLClampOptions",
    .name = "MLClampOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webnn.idl",
    .source_line = 223,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "MLOperatorOptions",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/MLClampOptions/dictionary-member/maxValue/eeb0e9d6bcb2f0a35d5c11c6", .name = "maxValue", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"maxValue\",\"static\":false,\"special\":[],\"type\":\"MLNumber\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "MLNumber", .name = "MLNumber", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 225, .structural_status = .integrated },
        .{ .id = "dictionary/MLClampOptions/dictionary-member/minValue/3b1811a7c7c1720ebf5542ee", .name = "minValue", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"minValue\",\"static\":false,\"special\":[],\"type\":\"MLNumber\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "MLNumber", .name = "MLNumber", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 224, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
