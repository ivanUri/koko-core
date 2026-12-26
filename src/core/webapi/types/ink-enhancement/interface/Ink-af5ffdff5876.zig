// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: ink-enhancement.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/Ink",
    .name = "Ink",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "ink-enhancement.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "Ink/operation/requestPresenter/2e54cf323cfbb147a8a75eb6", .name = "requestPresenter", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"requestPresenter\",\"static\":false,\"special\":[],\"type\":\"Promise<DelegatedInkTrailPresenter>\",\"returnType\":\"Promise<DelegatedInkTrailPresenter>\",\"arguments\":[{\"type\":\"InkPresenterParam\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "DelegatedInkTrailPresenter", .name = "DelegatedInkTrailPresenter", .nullable = false } } }, .return_type = .{ .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "DelegatedInkTrailPresenter", .name = "DelegatedInkTrailPresenter", .nullable = false } } }, .arguments = &.{ .{ .name = "param", .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "InkPresenterParam", .name = "InkPresenterParam", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "ink-enhancement.idl", .source_line = 8, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
