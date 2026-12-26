// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr-hit-test.idl:55
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/XRRayDirectionInit",
    .name = "XRRayDirectionInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webxr-hit-test.idl",
    .source_line = 55,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/XRRayDirectionInit/dictionary-member/w/0f382d59fa00b592a2b66b4a", .name = "w", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"w\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "webxr-hit-test.idl", .source_line = 59, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRRayDirectionInit/dictionary-member/x/6d8bdffa0f7d0f471f7e9994", .name = "x", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"x\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "webxr-hit-test.idl", .source_line = 56, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRRayDirectionInit/dictionary-member/y/8b4210c5a6c0cf57528fe68c", .name = "y", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"y\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "webxr-hit-test.idl", .source_line = 57, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRRayDirectionInit/dictionary-member/z/4db6da08328ea39c6ba21945", .name = "z", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"z\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "-1", .source_file = "webxr-hit-test.idl", .source_line = 58, .structural_status = .integrated }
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
