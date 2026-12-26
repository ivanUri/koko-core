// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: wasm-js-api.idl:93
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/TableDescriptor",
    .name = "TableDescriptor",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "wasm-js-api.idl",
    .source_line = 93,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/TableDescriptor/dictionary-member/address/b98836eb91d620f1e414ba42", .name = "address", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"address\",\"static\":false,\"special\":[],\"type\":\"AddressType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/AddressType", .kind = .enum, .native_kind = .enum, .idl = "AddressType", .name = "AddressType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "wasm-js-api.idl", .source_line = 97, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TableDescriptor/dictionary-member/element/2d77ca61e5a012f8b0ace192", .name = "element", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"element\",\"static\":false,\"special\":[],\"type\":\"TableKind\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/TableKind", .kind = .enum, .native_kind = .enum, .idl = "TableKind", .name = "TableKind", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "wasm-js-api.idl", .source_line = 94, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TableDescriptor/dictionary-member/initial/dea2345d42c1efff889b44f9", .name = "initial", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"initial\",\"static\":false,\"special\":[],\"type\":\"AddressValue\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/AddressValue", .kind = .typedef, .native_kind = .typedef, .idl = "AddressValue", .name = "AddressValue", .nullable = false, .target = &.{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "wasm-js-api.idl", .source_line = 95, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TableDescriptor/dictionary-member/maximum/4cdf1cad0a351bab87897ab6", .name = "maximum", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"maximum\",\"static\":false,\"special\":[],\"type\":\"AddressValue\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/AddressValue", .kind = .typedef, .native_kind = .typedef, .idl = "AddressValue", .name = "AddressValue", .nullable = false, .target = &.{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "wasm-js-api.idl", .source_line = 96, .structural_status = .integrated }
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
