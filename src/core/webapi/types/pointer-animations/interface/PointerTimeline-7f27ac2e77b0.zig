// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: pointer-animations.idl:19
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PointerTimeline",
    .name = "PointerTimeline",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "pointer-animations.idl",
    .source_line = 19,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "AnimationTimeline",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "PointerTimeline/attribute/axis/560799dac6034e6e5d3b2a76", .name = "axis", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"axis\",\"static\":false,\"special\":[],\"type\":\"PointerAxis\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/PointerAxis", .kind = .enum, .native_kind = .enum, .idl = "PointerAxis", .name = "PointerAxis", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "pointer-animations.idl", .source_line = 22, .structural_status = .integrated },
        structural.Member{ .id = "PointerTimeline/attribute/source/7b0acc7872f99d5c18a4a47b", .name = "source", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"source\",\"static\":false,\"special\":[],\"type\":\"Element?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Element", .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "pointer-animations.idl", .source_line = 21, .structural_status = .integrated },
        structural.Member{ .id = "PointerTimeline/constructor/constructor/b27f5204ef0db49d5ed0718f", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"PointerTimelineOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/PointerTimelineOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "PointerTimelineOptions", .name = "PointerTimelineOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "pointer-animations.idl", .source_line = 20, .structural_status = .integrated }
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
