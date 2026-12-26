// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: hid.idl:60
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/HIDConnectionEventInit",
    .name = "HIDConnectionEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "hid.idl",
    .source_line = 60,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/HIDConnectionEventInit/dictionary-member/device/cfc0bc052bfe1dbce7d92a91", .name = "device", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"device\",\"static\":false,\"special\":[],\"type\":\"HIDDevice\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/HIDDevice", .kind = .interface, .native_kind = .reference, .idl = "HIDDevice", .name = "HIDDevice", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "hid.idl", .source_line = 61, .structural_status = .integrated }},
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
