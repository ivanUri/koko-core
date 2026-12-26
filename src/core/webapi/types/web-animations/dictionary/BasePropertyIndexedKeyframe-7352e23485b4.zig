// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-animations.idl:114
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/BasePropertyIndexedKeyframe",
    .name = "BasePropertyIndexedKeyframe",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "web-animations.idl",
    .source_line = 114,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/BasePropertyIndexedKeyframe/operation/anonymous/065d0e6e5ea0d0f14097f918", .name = "operation", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(CompositeOperationOrAuto or sequence<CompositeOperationOrAuto>)composite=[\",\"returnType\":\"(CompositeOperationOrAuto or sequence<CompositeOperationOrAuto>)composite=[\",\"arguments\":[{\"type\":\"CompositeOperationOrAuto or sequence<CompositeOperationOrAuto\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/(CompositeOperationOrAuto or sequence<CompositeOperationOrAuto>)composite=[", .kind = .external, .native_kind = .reference, .idl = "(CompositeOperationOrAuto or sequence<CompositeOperationOrAuto>)composite=[", .name = "(CompositeOperationOrAuto or sequence<CompositeOperationOrAuto>)composite=[", .nullable = false }, .return_type = .{ .id = "external/(CompositeOperationOrAuto or sequence<CompositeOperationOrAuto>)composite=[", .kind = .external, .native_kind = .reference, .idl = "(CompositeOperationOrAuto or sequence<CompositeOperationOrAuto>)composite=[", .name = "(CompositeOperationOrAuto or sequence<CompositeOperationOrAuto>)composite=[", .nullable = false }, .arguments = &.{ .{ .name = ">", .type = .{ .id = "external/CompositeOperationOrAuto or sequence<CompositeOperationOrAuto", .kind = .external, .native_kind = .reference, .idl = "CompositeOperationOrAuto or sequence<CompositeOperationOrAuto", .name = "CompositeOperationOrAuto or sequence<CompositeOperationOrAuto", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "web-animations.idl", .source_line = 117, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/BasePropertyIndexedKeyframe/operation/anonymous/17bc02bc081595bf6da36f01", .name = "operation", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(DOMString or sequence<DOMString>)easing=[\",\"returnType\":\"(DOMString or sequence<DOMString>)easing=[\",\"arguments\":[{\"type\":\"DOMString or sequence<DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/(DOMString or sequence<DOMString>)easing=[", .kind = .external, .native_kind = .reference, .idl = "(DOMString or sequence<DOMString>)easing=[", .name = "(DOMString or sequence<DOMString>)easing=[", .nullable = false }, .return_type = .{ .id = "external/(DOMString or sequence<DOMString>)easing=[", .kind = .external, .native_kind = .reference, .idl = "(DOMString or sequence<DOMString>)easing=[", .name = "(DOMString or sequence<DOMString>)easing=[", .nullable = false }, .arguments = &.{ .{ .name = ">", .type = .{ .id = "external/DOMString or sequence<DOMString", .kind = .external, .native_kind = .reference, .idl = "DOMString or sequence<DOMString", .name = "DOMString or sequence<DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "web-animations.idl", .source_line = 116, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/BasePropertyIndexedKeyframe/operation/anonymous/903e5d4b9e8320d419644ee8", .name = "operation", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(double?or sequence<double?>)offset=[\",\"returnType\":\"(double?or sequence<double?>)offset=[\",\"arguments\":[{\"type\":\"double?or sequence<double?\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/(double?or sequence<double?>)offset=[", .kind = .external, .native_kind = .reference, .idl = "(double?or sequence<double?>)offset=[", .name = "(double?or sequence<double?>)offset=[", .nullable = false }, .return_type = .{ .id = "external/(double?or sequence<double?>)offset=[", .kind = .external, .native_kind = .reference, .idl = "(double?or sequence<double?>)offset=[", .name = "(double?or sequence<double?>)offset=[", .nullable = false }, .arguments = &.{ .{ .name = ">", .type = .{ .id = "external/double?or sequence<double", .kind = .external, .native_kind = .reference, .idl = "double?or sequence<double", .name = "double?or sequence<double", .nullable = true }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "web-animations.idl", .source_line = 115, .structural_status = .integrated }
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
