// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: install-element.idl:41
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/InstallResultEvent",
    .name = "InstallResultEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "install-element.idl",
    .source_line = 41,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "InstallResultEvent/attribute/result/5bcc6134da43f4d9874a2c73", .name = "result", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"result\",\"static\":false,\"special\":[],\"type\":\"InstallResult\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/InstallResult", .kind = .@"enum", .native_kind = .@"enum", .idl = "InstallResult", .name = "InstallResult", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "install-element.idl", .source_line = 44, .structural_status = .integrated }, structural.Member{ .id = "InstallResultEvent/constructor/constructor/9c271b2d8157a157f17ceca0", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"InstallResultEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/InstallResultEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "InstallResultEventInit", .name = "InstallResultEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "install-element.idl", .source_line = 42, .structural_status = .integrated } },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
