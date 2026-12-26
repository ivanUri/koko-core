// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: element-capture.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/RestrictionTarget",
    .name = "RestrictionTarget",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "element-capture.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "RestrictionTarget/operation/fromElement/caffc790607f202352566852", .name = "fromElement", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"fromElement\",\"static\":true,\"special\":[],\"type\":\"Promise<RestrictionTarget>\",\"returnType\":\"Promise<RestrictionTarget>\",\"arguments\":[{\"type\":\"Element\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = true, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "RestrictionTarget", .name = "RestrictionTarget", .nullable = false } } }, .return_type = .{ .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "RestrictionTarget", .name = "RestrictionTarget", .nullable = false } } }, .arguments = &.{ .{ .name = "element", .type = .{ .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "element-capture.idl", .source_line = 8, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
