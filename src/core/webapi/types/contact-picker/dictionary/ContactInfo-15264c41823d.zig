// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: contact-picker.idl:28
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ContactInfo",
    .name = "ContactInfo",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "contact-picker.idl",
    .source_line = 28,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/ContactInfo/dictionary-member/address/b98836eb91d620f1e414ba42", .name = "address", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"address\",\"static\":false,\"special\":[],\"type\":\"sequence<ContactAddress>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/ContactAddress", .kind = .interface, .native_kind = .reference, .idl = "ContactAddress", .name = "ContactAddress", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "contact-picker.idl", .source_line = 29, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ContactInfo/dictionary-member/email/67244e4724ffa256afa2c11b", .name = "email", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"email\",\"static\":false,\"special\":[],\"type\":\"sequence<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "contact-picker.idl", .source_line = 30, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ContactInfo/dictionary-member/icon/79c97a57e11d2260efb0b233", .name = "icon", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"icon\",\"static\":false,\"special\":[],\"type\":\"sequence<Blob>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/Blob", .kind = .interface, .native_kind = .reference, .idl = "Blob", .name = "Blob", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "contact-picker.idl", .source_line = 31, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ContactInfo/dictionary-member/name/4d2fff7f377ba8c44a3286a5", .name = "name", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"sequence<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "contact-picker.idl", .source_line = 32, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ContactInfo/dictionary-member/tel/8bf65daa2256e0158276f032", .name = "tel", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"tel\",\"static\":false,\"special\":[],\"type\":\"sequence<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "contact-picker.idl", .source_line = 33, .structural_status = .integrated }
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
