// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-nfc.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/NDEFMessage",
    .name = "NDEFMessage",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "web-nfc.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "NDEFMessage/attribute/records/f1f6862f1a1e3af0a9cbecf6", .name = "records", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"records\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<NDEFRecord>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/interface/NDEFRecord", .kind = .interface, .native_kind = .reference, .idl = "NDEFRecord", .name = "NDEFRecord", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-nfc.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "NDEFMessage/constructor/constructor/ba1d29106044efe4ee76a3bb", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"NDEFMessageInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "messageInit", .type = .{ .id = "webref/dictionary/NDEFMessageInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "NDEFMessageInit", .name = "NDEFMessageInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "web-nfc.idl", .source_line = 8, .structural_status = .integrated }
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
