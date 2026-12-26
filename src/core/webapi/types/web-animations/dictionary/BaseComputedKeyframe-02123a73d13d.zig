// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-animations.idl:107
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/BaseComputedKeyframe",
    .name = "BaseComputedKeyframe",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "web-animations.idl",
    .source_line = 107,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/BaseComputedKeyframe/dictionary-member/composite/02d67d7b1d668ce9389df507", .name = "composite", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"composite\",\"static\":false,\"special\":[],\"type\":\"CompositeOperationOrAuto\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/CompositeOperationOrAuto", .kind = .enum, .native_kind = .enum, .idl = "CompositeOperationOrAuto", .name = "CompositeOperationOrAuto", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"auto\"", .source_file = "web-animations.idl", .source_line = 111, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/BaseComputedKeyframe/dictionary-member/computedOffset/6bf00d4f0e9fc5a668a3eb88", .name = "computedOffset", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"computedOffset\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-animations.idl", .source_line = 109, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/BaseComputedKeyframe/dictionary-member/easing/e884f4528d55aded97fe4d48", .name = "easing", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"easing\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"linear\"", .source_file = "web-animations.idl", .source_line = 110, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/BaseComputedKeyframe/dictionary-member/offset/e3fd460ee9f7ad99a96ce598", .name = "offset", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"offset\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "web-animations.idl", .source_line = 108, .structural_status = .integrated }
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
