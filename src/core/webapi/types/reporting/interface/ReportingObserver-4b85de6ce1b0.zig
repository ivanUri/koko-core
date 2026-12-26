// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: reporting.idl:16
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ReportingObserver",
    .name = "ReportingObserver",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "reporting.idl",
    .source_line = 16,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "ReportingObserver/constructor/constructor/580ce8bbca5558223c905754", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"ReportingObserverCallback\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"ReportingObserverOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "callback", .type = .{ .id = "webref/callback/ReportingObserverCallback", .kind = .callback, .native_kind = .callback, .idl = "ReportingObserverCallback", .name = "ReportingObserverCallback", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/ReportingObserverOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "ReportingObserverOptions", .name = "ReportingObserverOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "reporting.idl", .source_line = 17, .structural_status = .integrated },
        structural.Member{ .id = "ReportingObserver/operation/disconnect/66d641eaabf15f9efb01e79f", .name = "disconnect", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"disconnect\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "reporting.idl", .source_line = 19, .structural_status = .integrated },
        structural.Member{ .id = "ReportingObserver/operation/observe/735dd49e3ab6bcc3cb953163", .name = "observe", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"observe\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "reporting.idl", .source_line = 18, .structural_status = .integrated },
        structural.Member{ .id = "ReportingObserver/operation/takeRecords/ddf2608c1c5571ca569049aa", .name = "takeRecords", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"takeRecords\",\"static\":false,\"special\":[],\"type\":\"ReportList\",\"returnType\":\"ReportList\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/ReportList", .kind = .typedef, .native_kind = .typedef, .idl = "ReportList", .name = "ReportList", .nullable = false, .target = &.{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } }, .return_type = .{ .id = "webref/typedef/ReportList", .kind = .typedef, .native_kind = .typedef, .idl = "ReportList", .name = "ReportList", .nullable = false, .target = &.{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } }, .arguments = &.{}, .default_value = "", .source_file = "reporting.idl", .source_line = 20, .structural_status = .integrated }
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
