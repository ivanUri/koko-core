// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: SVG.idl:274
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ShadowAnimation",
    .name = "ShadowAnimation",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "SVG.idl",
    .source_line = 274,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = false,
    .inheritance = "Animation",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "ShadowAnimation/attribute/sourceAnimation/0352dea132a10066317e83b0", .name = "sourceAnimation", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"sourceAnimation\",\"static\":false,\"special\":[],\"type\":\"Animation\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Animation", .kind = .interface, .native_kind = .reference, .idl = "Animation", .name = "Animation", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 276, .structural_status = .integrated }, structural.Member{ .id = "ShadowAnimation/constructor/constructor/b91197d40d5b2d4a85df5cb7", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"Animation\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"(Element or CSSPseudoElement)\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "source", .type = .{ .id = "webref/interface/Animation", .kind = .interface, .native_kind = .reference, .idl = "Animation", .name = "Animation", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "newTarget", .type = .{ .id = "union/4f52c2c4c83a84fee835182b", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/typedef/Element", .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = false }, .{ .id = "webref/interface/CSSPseudoElement", .kind = .interface, .native_kind = .reference, .idl = "CSSPseudoElement", .name = "CSSPseudoElement", .nullable = false } } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "SVG.idl", .source_line = 275, .structural_status = .integrated } },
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
