// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-encoded-transform.idl:165
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/RTCRtpScriptTransform",
    .name = "RTCRtpScriptTransform",
    .kind = .interface,
    .specification = "WEBRTC",
    .source_file = "webrtc-encoded-transform.idl",
    .source_line = 165,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "RTCRtpScriptTransform/constructor/constructor/56ac12e1867bda70e8b3254d", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"WorkerOrWorkerAndParameters\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"any\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"sequence<object>\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "workerOrWorkerAndParameters", .type = .{ .id = "webref/typedef/WorkerOrWorkerAndParameters", .kind = .typedef, .native_kind = .typedef, .idl = "WorkerOrWorkerAndParameters", .name = "WorkerOrWorkerAndParameters", .nullable = false, .target = &.{ .id = "union/d289cf99dc3d25635603c208", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "transfer", .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{.{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }} }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webrtc-encoded-transform.idl", .source_line = 166, .structural_status = .integrated }},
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
