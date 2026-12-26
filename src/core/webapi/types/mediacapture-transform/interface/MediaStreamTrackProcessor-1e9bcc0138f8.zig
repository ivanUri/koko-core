// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediacapture-transform.idl:12
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/MediaStreamTrackProcessor",
    .name = "MediaStreamTrackProcessor",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "mediacapture-transform.idl",
    .source_line = 12,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{ "DedicatedWorker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "MediaStreamTrackProcessor/attribute/discardedFrames/6d383a4c4181c721b258122b", .name = "discardedFrames", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"discardedFrames\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-transform.idl", .source_line = 15, .structural_status = .integrated },
        structural.Member{ .id = "MediaStreamTrackProcessor/attribute/readable/54969fa8e6f1ce896536efe6", .name = "readable", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"readable\",\"static\":false,\"special\":[],\"type\":\"ReadableStream\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/ReadableStream", .kind = .interface, .native_kind = .reference, .idl = "ReadableStream", .name = "ReadableStream", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-transform.idl", .source_line = 14, .structural_status = .integrated },
        structural.Member{ .id = "MediaStreamTrackProcessor/attribute/totalFrames/734cd8cb7299f52dc21c086f", .name = "totalFrames", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"totalFrames\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-transform.idl", .source_line = 16, .structural_status = .integrated },
        structural.Member{ .id = "MediaStreamTrackProcessor/constructor/constructor/5c4d1d817acfce78690bab29", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"MediaStreamTrackProcessorInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "init", .type = .{ .id = "webref/dictionary/MediaStreamTrackProcessorInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaStreamTrackProcessorInit", .name = "MediaStreamTrackProcessorInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "mediacapture-transform.idl", .source_line = 13, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
