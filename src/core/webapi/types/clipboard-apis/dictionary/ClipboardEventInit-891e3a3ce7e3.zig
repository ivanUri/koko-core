// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: clipboard-apis.idl:6
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ClipboardEventInit",
    .name = "ClipboardEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "clipboard-apis.idl",
    .source_line = 6,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/ClipboardEventInit/dictionary-member/clipboardData/7d0e11e093455d109bc6996a", .name = "clipboardData", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"clipboardData\",\"static\":false,\"special\":[],\"type\":\"DataTransfer?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DataTransfer", .kind = .interface, .native_kind = .reference, .idl = "DataTransfer", .name = "DataTransfer", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "clipboard-apis.idl", .source_line = 7, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .dictionary,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
