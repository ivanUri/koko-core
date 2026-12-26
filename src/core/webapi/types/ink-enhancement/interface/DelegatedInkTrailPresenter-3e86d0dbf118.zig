// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: ink-enhancement.idl:17
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/DelegatedInkTrailPresenter",
    .name = "DelegatedInkTrailPresenter",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "ink-enhancement.idl",
    .source_line = 17,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "DelegatedInkTrailPresenter/attribute/presentationArea/426b48134e6f4158c3c3a50e", .name = "presentationArea", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"presentationArea\",\"static\":false,\"special\":[],\"type\":\"Element?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Element", .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "ink-enhancement.idl", .source_line = 18, .structural_status = .integrated },
        structural.Member{ .id = "DelegatedInkTrailPresenter/operation/updateInkTrailStartPoint/277f8ce92fe06eef9cc20c42", .name = "updateInkTrailStartPoint", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"updateInkTrailStartPoint\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"PointerEvent\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"InkTrailStyle\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "event", .type = .{ .id = "webref/interface/PointerEvent", .kind = .interface, .native_kind = .reference, .idl = "PointerEvent", .name = "PointerEvent", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "style", .type = .{ .id = "webref/dictionary/InkTrailStyle", .kind = .dictionary, .native_kind = .dictionary, .idl = "InkTrailStyle", .name = "InkTrailStyle", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "ink-enhancement.idl", .source_line = 20, .structural_status = .integrated }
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
