// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: hid.idl:24
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/HIDDeviceRequestOptions",
    .name = "HIDDeviceRequestOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "hid.idl",
    .source_line = 24,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/HIDDeviceRequestOptions/dictionary-member/exclusionFilters/d0a539f8c24043f835f1e41c", .name = "exclusionFilters", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"exclusionFilters\",\"static\":false,\"special\":[],\"type\":\"sequence<HIDDeviceFilter>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/HIDDeviceFilter", .kind = .dictionary, .native_kind = .dictionary, .idl = "HIDDeviceFilter", .name = "HIDDeviceFilter", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "hid.idl", .source_line = 26, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HIDDeviceRequestOptions/dictionary-member/filters/abd580074238f4ace4a2dd25", .name = "filters", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"filters\",\"static\":false,\"special\":[],\"type\":\"sequence<HIDDeviceFilter>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/HIDDeviceFilter", .kind = .dictionary, .native_kind = .dictionary, .idl = "HIDDeviceFilter", .name = "HIDDeviceFilter", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "hid.idl", .source_line = 25, .structural_status = .integrated }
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
