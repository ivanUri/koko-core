// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-nfc.idl:12
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/NDEFMessageInit",
    .name = "NDEFMessageInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "web-nfc.idl",
    .source_line = 12,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/NDEFMessageInit/dictionary-member/records/6511caec17498833b5fd53bd", .name = "records", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"records\",\"static\":false,\"special\":[],\"type\":\"sequence<NDEFRecordInit>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/NDEFRecordInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "NDEFRecordInit", .name = "NDEFRecordInit", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-nfc.idl", .source_line = 13, .structural_status = .integrated }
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
