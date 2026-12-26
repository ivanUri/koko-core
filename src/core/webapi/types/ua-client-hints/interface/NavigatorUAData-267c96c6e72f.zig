// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: ua-client-hints.idl:32
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/NavigatorUAData",
    .name = "NavigatorUAData",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "ua-client-hints.idl",
    .source_line = 32,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "NavigatorUAData/attribute/brands/317da8e1f7c4401394f1477d", .name = "brands", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"brands\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<NavigatorUABrandVersion>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/NavigatorUABrandVersion", .kind = .dictionary, .native_kind = .dictionary, .idl = "NavigatorUABrandVersion", .name = "NavigatorUABrandVersion", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "ua-client-hints.idl", .source_line = 33, .structural_status = .integrated },
        structural.Member{ .id = "NavigatorUAData/attribute/mobile/efe66f4b06290ee1915bf921", .name = "mobile", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"mobile\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "ua-client-hints.idl", .source_line = 34, .structural_status = .integrated },
        structural.Member{ .id = "NavigatorUAData/attribute/platform/8a862485b4849e51fe784131", .name = "platform", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"platform\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "ua-client-hints.idl", .source_line = 35, .structural_status = .integrated },
        structural.Member{ .id = "NavigatorUAData/operation/getHighEntropyValues/46b392491130a6408c21a57d", .name = "getHighEntropyValues", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getHighEntropyValues\",\"static\":false,\"special\":[],\"type\":\"Promise<UADataValues>\",\"returnType\":\"Promise<UADataValues>\",\"arguments\":[{\"type\":\"sequence<DOMString>\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/UADataValues", .kind = .dictionary, .native_kind = .dictionary, .idl = "UADataValues", .name = "UADataValues", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/UADataValues", .kind = .dictionary, .native_kind = .dictionary, .idl = "UADataValues", .name = "UADataValues", .nullable = false } } }, .arguments = &.{ .{ .name = "hints", .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "ua-client-hints.idl", .source_line = 36, .structural_status = .integrated },
        structural.Member{ .id = "NavigatorUAData/operation/toJSON/3da79492b921224a8e62b1d1", .name = "toJSON", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"toJSON\",\"static\":false,\"special\":[],\"type\":\"UALowEntropyJSON\",\"returnType\":\"UALowEntropyJSON\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/UALowEntropyJSON", .kind = .dictionary, .native_kind = .dictionary, .idl = "UALowEntropyJSON", .name = "UALowEntropyJSON", .nullable = false }, .return_type = .{ .id = "webref/dictionary/UALowEntropyJSON", .kind = .dictionary, .native_kind = .dictionary, .idl = "UALowEntropyJSON", .name = "UALowEntropyJSON", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "ua-client-hints.idl", .source_line = 37, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/html/NavigatorUAData.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
