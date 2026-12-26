// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcodecs.idl:523
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ImageTrackList",
    .name = "ImageTrackList",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webcodecs.idl",
    .source_line = 523,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "DedicatedWorker", "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "ImageTrackList/attribute/length/f8671a7b109523ac9da76547", .name = "length", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 527, .structural_status = .integrated },
        structural.Member{ .id = "ImageTrackList/attribute/ready/6a50377e1cd286d53db47811", .name = "ready", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"ready\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 526, .structural_status = .integrated },
        structural.Member{ .id = "ImageTrackList/attribute/selectedIndex/1048bddce559c86ede63c0dc", .name = "selectedIndex", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"selectedIndex\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 528, .structural_status = .integrated },
        structural.Member{ .id = "ImageTrackList/attribute/selectedTrack/3010cfcc68040f33badec264", .name = "selectedTrack", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"selectedTrack\",\"static\":false,\"special\":[],\"type\":\"ImageTrack?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/ImageTrack", .kind = .interface, .native_kind = .reference, .idl = "ImageTrack", .name = "ImageTrack", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 529, .structural_status = .integrated },
        structural.Member{ .id = "ImageTrackList/operation/ImageTrack/512f363462d408dd27073326", .name = "ImageTrack", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"ImageTrack\",\"static\":false,\"special\":[\"getter\"],\"type\":\"\",\"returnType\":\"\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "index", .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webcodecs.idl", .source_line = 524, .structural_status = .integrated }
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
