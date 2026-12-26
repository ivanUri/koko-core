// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediaqueries-5.idl:20
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PreferenceManager",
    .name = "PreferenceManager",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "mediaqueries-5.idl",
    .source_line = 20,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "PreferenceManager/attribute/colorScheme/7071b1ff6e6a57bd2b088ac1", .name = "colorScheme", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"colorScheme\",\"static\":false,\"special\":[],\"type\":\"PreferenceObject\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/PreferenceObject", .kind = .interface, .native_kind = .reference, .idl = "PreferenceObject", .name = "PreferenceObject", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediaqueries-5.idl", .source_line = 21, .structural_status = .integrated },
        structural.Member{ .id = "PreferenceManager/attribute/contrast/912138f999d43b4e51bcb249", .name = "contrast", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"contrast\",\"static\":false,\"special\":[],\"type\":\"PreferenceObject\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/PreferenceObject", .kind = .interface, .native_kind = .reference, .idl = "PreferenceObject", .name = "PreferenceObject", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediaqueries-5.idl", .source_line = 22, .structural_status = .integrated },
        structural.Member{ .id = "PreferenceManager/attribute/reducedData/f2bb4646860097dc31dcddd1", .name = "reducedData", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"reducedData\",\"static\":false,\"special\":[],\"type\":\"PreferenceObject\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/PreferenceObject", .kind = .interface, .native_kind = .reference, .idl = "PreferenceObject", .name = "PreferenceObject", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediaqueries-5.idl", .source_line = 25, .structural_status = .integrated },
        structural.Member{ .id = "PreferenceManager/attribute/reducedMotion/6172078b5a1b8db5331c7633", .name = "reducedMotion", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"reducedMotion\",\"static\":false,\"special\":[],\"type\":\"PreferenceObject\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/PreferenceObject", .kind = .interface, .native_kind = .reference, .idl = "PreferenceObject", .name = "PreferenceObject", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediaqueries-5.idl", .source_line = 23, .structural_status = .integrated },
        structural.Member{ .id = "PreferenceManager/attribute/reducedTransparency/c40688b264d34e315d64d77d", .name = "reducedTransparency", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"reducedTransparency\",\"static\":false,\"special\":[],\"type\":\"PreferenceObject\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/PreferenceObject", .kind = .interface, .native_kind = .reference, .idl = "PreferenceObject", .name = "PreferenceObject", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediaqueries-5.idl", .source_line = 24, .structural_status = .integrated }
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
