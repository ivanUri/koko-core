// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediacapture-handle-actions.idl:19
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CaptureActionEvent",
    .name = "CaptureActionEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "mediacapture-handle-actions.idl",
    .source_line = 19,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CaptureActionEvent/attribute/action/689e40c68823dc42e2ef53cf", .name = "action", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"action\",\"static\":false,\"special\":[],\"type\":\"CaptureAction\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/CaptureAction", .kind = .enum, .native_kind = .enum, .idl = "CaptureAction", .name = "CaptureAction", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-handle-actions.idl", .source_line = 21, .structural_status = .integrated },
        structural.Member{ .id = "CaptureActionEvent/constructor/constructor/4cf3937777cafbe4621480ef", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"CaptureActionEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "init", .type = .{ .id = "webref/dictionary/CaptureActionEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "CaptureActionEventInit", .name = "CaptureActionEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "mediacapture-handle-actions.idl", .source_line = 20, .structural_status = .integrated }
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
