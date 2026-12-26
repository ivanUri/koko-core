// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: wasm-js-api.idl:78
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/Memory",
    .name = "Memory",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "wasm-js-api.idl",
    .source_line = 78,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "*" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "Memory/attribute/buffer/2a923150fd26ff18e523d912", .name = "buffer", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"buffer\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "wasm-js-api.idl", .source_line = 83, .structural_status = .integrated },
        structural.Member{ .id = "Memory/constructor/constructor/7274532162faa1019b54400d", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"MemoryDescriptor\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "descriptor", .type = .{ .id = "webref/dictionary/MemoryDescriptor", .kind = .dictionary, .native_kind = .dictionary, .idl = "MemoryDescriptor", .name = "MemoryDescriptor", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "wasm-js-api.idl", .source_line = 79, .structural_status = .integrated },
        structural.Member{ .id = "Memory/operation/grow/1d469364d2c2b427725b31d1", .name = "grow", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"grow\",\"static\":false,\"special\":[],\"type\":\"AddressValue\",\"returnType\":\"AddressValue\",\"arguments\":[{\"type\":\"AddressValue\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/AddressValue", .kind = .typedef, .native_kind = .typedef, .idl = "AddressValue", .name = "AddressValue", .nullable = false, .target = &.{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false } }, .return_type = .{ .id = "webref/typedef/AddressValue", .kind = .typedef, .native_kind = .typedef, .idl = "AddressValue", .name = "AddressValue", .nullable = false, .target = &.{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false } }, .arguments = &.{ .{ .name = "delta", .type = .{ .id = "webref/typedef/AddressValue", .kind = .typedef, .native_kind = .typedef, .idl = "AddressValue", .name = "AddressValue", .nullable = false, .target = &.{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "wasm-js-api.idl", .source_line = 80, .structural_status = .integrated },
        structural.Member{ .id = "Memory/operation/toFixedLengthBuffer/c3ba16500c22af8bb71af0ae", .name = "toFixedLengthBuffer", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"toFixedLengthBuffer\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer\",\"returnType\":\"ArrayBuffer\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .return_type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "wasm-js-api.idl", .source_line = 81, .structural_status = .integrated },
        structural.Member{ .id = "Memory/operation/toResizableBuffer/80049f2f04b411ff9fcc34f8", .name = "toResizableBuffer", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"toResizableBuffer\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer\",\"returnType\":\"ArrayBuffer\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .return_type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "wasm-js-api.idl", .source_line = 82, .structural_status = .integrated }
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
