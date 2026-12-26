// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: fenced-frame.idl:73
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/Fence",
    .name = "Fence",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "fenced-frame.idl",
    .source_line = 73,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "Fence/operation/disableUntrustedNetwork/32071d50d65ea67e7038a833", .name = "disableUntrustedNetwork", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"disableUntrustedNetwork\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "fenced-frame.idl", .source_line = 77, .structural_status = .integrated },
        structural.Member{ .id = "Fence/operation/getNestedConfigs/81f6fcb5e6af7351afafeeb6", .name = "getNestedConfigs", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getNestedConfigs\",\"static\":false,\"special\":[],\"type\":\"sequence<FencedFrameConfig>\",\"returnType\":\"sequence<FencedFrameConfig>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/FencedFrameConfig", .kind = .interface, .native_kind = .reference, .idl = "FencedFrameConfig", .name = "FencedFrameConfig", .nullable = false } } }, .return_type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/FencedFrameConfig", .kind = .interface, .native_kind = .reference, .idl = "FencedFrameConfig", .name = "FencedFrameConfig", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "fenced-frame.idl", .source_line = 76, .structural_status = .integrated },
        structural.Member{ .id = "Fence/operation/notifyEvent/b2eec202fe2c8bb25b2310a7", .name = "notifyEvent", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"notifyEvent\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"Event\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "event", .type = .{ .id = "webref/interface/Event", .kind = .interface, .native_kind = .reference, .idl = "Event", .name = "Event", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "fenced-frame.idl", .source_line = 78, .structural_status = .integrated },
        structural.Member{ .id = "Fence/operation/reportEvent/55b618908c9b90a60148ef31", .name = "reportEvent", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"reportEvent\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"ReportEventType\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "event", .type = .{ .id = "webref/typedef/ReportEventType", .kind = .typedef, .native_kind = .typedef, .idl = "ReportEventType", .name = "ReportEventType", .nullable = false, .target = &.{ .id = "union/3dfabf43ecf6ca41b12975e7", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "fenced-frame.idl", .source_line = 74, .structural_status = .integrated },
        structural.Member{ .id = "Fence/operation/setReportEventDataForAutomaticBeacons/e876dae3ddd70a63e041056e", .name = "setReportEventDataForAutomaticBeacons", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"setReportEventDataForAutomaticBeacons\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"FenceEvent\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "event", .type = .{ .id = "webref/dictionary/FenceEvent", .kind = .dictionary, .native_kind = .dictionary, .idl = "FenceEvent", .name = "FenceEvent", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "fenced-frame.idl", .source_line = 75, .structural_status = .integrated }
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
