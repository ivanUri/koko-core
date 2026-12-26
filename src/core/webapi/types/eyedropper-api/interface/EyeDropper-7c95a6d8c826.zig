// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: eyedropper-api.idl:15
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/EyeDropper",
    .name = "EyeDropper",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "eyedropper-api.idl",
    .source_line = 15,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "EyeDropper/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "eyedropper-api.idl", .source_line = 16, .structural_status = .integrated },
        structural.Member{ .id = "EyeDropper/operation/open/3420f2158ade2f1b83551a5c", .name = "open", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"open\",\"static\":false,\"special\":[],\"type\":\"Promise<ColorSelectionResult>\",\"returnType\":\"Promise<ColorSelectionResult>\",\"arguments\":[{\"type\":\"ColorSelectionOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/ColorSelectionResult", .kind = .dictionary, .native_kind = .dictionary, .idl = "ColorSelectionResult", .name = "ColorSelectionResult", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/ColorSelectionResult", .kind = .dictionary, .native_kind = .dictionary, .idl = "ColorSelectionResult", .name = "ColorSelectionResult", .nullable = false } } }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/ColorSelectionOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "ColorSelectionOptions", .name = "ColorSelectionOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "eyedropper-api.idl", .source_line = 17, .structural_status = .integrated }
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
