// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: serial.idl:17
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/Serial",
    .name = "Serial",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "serial.idl",
    .source_line = 17,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "DedicatedWorker", "Window" },
    .secure_context = true,
    .inheritance = "EventTarget",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "Serial/attribute/onconnect/ab6064e717c29a47c67a0102", .name = "onconnect", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onconnect\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "serial.idl", .source_line = 18, .structural_status = .integrated },
        structural.Member{ .id = "Serial/attribute/ondisconnect/8a21abf0919fcb95b977faab", .name = "ondisconnect", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"ondisconnect\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "serial.idl", .source_line = 19, .structural_status = .integrated },
        structural.Member{ .id = "Serial/operation/getPorts/56ff24717413e5f38513b0c3", .name = "getPorts", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getPorts\",\"static\":false,\"special\":[],\"type\":\"Promise<sequence<SerialPort>>\",\"returnType\":\"Promise<sequence<SerialPort>>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "serial.idl", .source_line = 20, .structural_status = .integrated },
        structural.Member{ .id = "Serial/operation/requestPort/623e5560a7665d811e235763", .name = "requestPort", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"requestPort\",\"static\":false,\"special\":[],\"type\":\"Promise<SerialPort>\",\"returnType\":\"Promise<SerialPort>\",\"arguments\":[{\"type\":\"SerialPortRequestOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/SerialPort", .kind = .interface, .native_kind = .reference, .idl = "SerialPort", .name = "SerialPort", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/SerialPort", .kind = .interface, .native_kind = .reference, .idl = "SerialPort", .name = "SerialPort", .nullable = false } } }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/SerialPortRequestOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "SerialPortRequestOptions", .name = "SerialPortRequestOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "serial.idl", .source_line = 21, .structural_status = .integrated }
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
