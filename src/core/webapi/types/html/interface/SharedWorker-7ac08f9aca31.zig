// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2832
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SharedWorker",
    .name = "SharedWorker",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2832,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "EventTarget",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "SharedWorker/attribute/onerror/63aa3ccd4ea524bd5609c68e", .name = "onerror", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onerror\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = .{ .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2807, .structural_status = .integrated },
        .{ .id = "SharedWorker/attribute/port/45fd9a075ffc5ff640708d0a", .name = "port", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"port\",\"static\":false,\"special\":[],\"type\":\"MessagePort\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "MessagePort", .name = "MessagePort", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2835, .structural_status = .integrated },
        .{ .id = "SharedWorker/constructor/constructor/30811c3687d6090937d470b5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"(TrustedScriptURL or USVString)\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"(DOMString or SharedWorkerOptions)\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "scriptURL", .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "TrustedScriptURL", .name = "TrustedScriptURL", .nullable = false }, .{ .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false } } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "SharedWorkerOptions", .name = "SharedWorkerOptions", .nullable = false } } }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 2833, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/workers/shared_worker.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};
