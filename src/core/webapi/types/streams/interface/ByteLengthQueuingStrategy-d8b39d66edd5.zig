// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: streams.idl:212
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ByteLengthQueuingStrategy",
    .name = "ByteLengthQueuingStrategy",
    .kind = .interface,
    .specification = "STREAMS",
    .source_file = "streams.idl",
    .source_line = 212,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "*" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "ByteLengthQueuingStrategy/attribute/highWaterMark/cd2bdcb88300bd0542e007ba", .name = "highWaterMark", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"highWaterMark\",\"static\":false,\"special\":[],\"type\":\"unrestricted double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 215, .structural_status = .integrated },
        structural.Member{ .id = "ByteLengthQueuingStrategy/attribute/size/54b5406c4027ceb7c1acdec8", .name = "size", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"size\",\"static\":false,\"special\":[],\"type\":\"Function\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/callback/Function", .kind = .callback, .native_kind = .callback, .idl = "Function", .name = "Function", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 216, .structural_status = .integrated },
        structural.Member{ .id = "ByteLengthQueuingStrategy/constructor/constructor/c5a5265801d4c3117df5e0bf", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"QueuingStrategyInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "init", .type = .{ .id = "webref/dictionary/QueuingStrategyInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "QueuingStrategyInit", .name = "QueuingStrategyInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "streams.idl", .source_line = 213, .structural_status = .integrated }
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
