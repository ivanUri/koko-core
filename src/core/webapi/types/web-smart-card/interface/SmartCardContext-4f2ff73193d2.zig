// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-smart-card.idl:22
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SmartCardContext",
    .name = "SmartCardContext",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "web-smart-card.idl",
    .source_line = 22,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "DedicatedWorker", "SharedWorker", "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "SmartCardContext/operation/connect/6dad681931c37549dec6bf63", .name = "connect", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"connect\",\"static\":false,\"special\":[],\"type\":\"Promise<SmartCardConnectResult>\",\"returnType\":\"Promise<SmartCardConnectResult>\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"SmartCardAccessMode\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"SmartCardConnectOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{.{ .id = "webref/dictionary/SmartCardConnectResult", .kind = .dictionary, .native_kind = .dictionary, .idl = "SmartCardConnectResult", .name = "SmartCardConnectResult", .nullable = false }} }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{.{ .id = "webref/dictionary/SmartCardConnectResult", .kind = .dictionary, .native_kind = .dictionary, .idl = "SmartCardConnectResult", .name = "SmartCardConnectResult", .nullable = false }} }, .arguments = &.{ .{ .name = "readerName", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "accessMode", .type = .{ .id = "webref/enum/SmartCardAccessMode", .kind = .@"enum", .native_kind = .@"enum", .idl = "SmartCardAccessMode", .name = "SmartCardAccessMode", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/SmartCardConnectOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "SmartCardConnectOptions", .name = "SmartCardConnectOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "web-smart-card.idl", .source_line = 29, .structural_status = .integrated }, structural.Member{ .id = "SmartCardContext/operation/getStatusChange/fcc8d5437a4730da92ec2bb9", .name = "getStatusChange", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getStatusChange\",\"static\":false,\"special\":[],\"type\":\"Promise<sequence<SmartCardReaderStateOut>>\",\"returnType\":\"Promise<sequence<SmartCardReaderStateOut>>\",\"arguments\":[{\"type\":\"sequence<SmartCardReaderStateIn>\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"SmartCardGetStatusChangeOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{.{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false }} }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{.{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false }} }, .arguments = &.{ .{ .name = "readerStates", .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{.{ .id = "webref/dictionary/SmartCardReaderStateIn", .kind = .dictionary, .native_kind = .dictionary, .idl = "SmartCardReaderStateIn", .name = "SmartCardReaderStateIn", .nullable = false }} }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/SmartCardGetStatusChangeOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "SmartCardGetStatusChangeOptions", .name = "SmartCardGetStatusChangeOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "web-smart-card.idl", .source_line = 25, .structural_status = .integrated }, structural.Member{ .id = "SmartCardContext/operation/listReaders/341fa7db43f461599e1e51a1", .name = "listReaders", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"listReaders\",\"static\":false,\"special\":[],\"type\":\"Promise<sequence<DOMString>>\",\"returnType\":\"Promise<sequence<DOMString>>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{.{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false }} }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{.{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false }} }, .arguments = &.{}, .default_value = "", .source_file = "web-smart-card.idl", .source_line = 23, .structural_status = .integrated } },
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
