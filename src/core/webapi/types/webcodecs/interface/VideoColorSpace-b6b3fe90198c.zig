// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcodecs.idl:442
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/VideoColorSpace",
    .name = "VideoColorSpace",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webcodecs.idl",
    .source_line = 442,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "DedicatedWorker", "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "VideoColorSpace/attribute/fullRange/6127645b84ec727cb7038a3b", .name = "fullRange", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"fullRange\",\"static\":false,\"special\":[],\"type\":\"boolean?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 448, .structural_status = .integrated },
        structural.Member{ .id = "VideoColorSpace/attribute/matrix/0559ff79ad40374ee7e70d95", .name = "matrix", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"matrix\",\"static\":false,\"special\":[],\"type\":\"VideoMatrixCoefficients?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/VideoMatrixCoefficients", .kind = .enum, .native_kind = .enum, .idl = "VideoMatrixCoefficients", .name = "VideoMatrixCoefficients", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 447, .structural_status = .integrated },
        structural.Member{ .id = "VideoColorSpace/attribute/primaries/5278f5b5cd550e161eca5a8f", .name = "primaries", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"primaries\",\"static\":false,\"special\":[],\"type\":\"VideoColorPrimaries?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/VideoColorPrimaries", .kind = .enum, .native_kind = .enum, .idl = "VideoColorPrimaries", .name = "VideoColorPrimaries", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 445, .structural_status = .integrated },
        structural.Member{ .id = "VideoColorSpace/attribute/transfer/0361a70460f5973c402cbbcb", .name = "transfer", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"transfer\",\"static\":false,\"special\":[],\"type\":\"VideoTransferCharacteristics?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/VideoTransferCharacteristics", .kind = .enum, .native_kind = .enum, .idl = "VideoTransferCharacteristics", .name = "VideoTransferCharacteristics", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 446, .structural_status = .integrated },
        structural.Member{ .id = "VideoColorSpace/constructor/constructor/51c9f00748d5af23aafeed55", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"VideoColorSpaceInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "init", .type = .{ .id = "webref/dictionary/VideoColorSpaceInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "VideoColorSpaceInit", .name = "VideoColorSpaceInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webcodecs.idl", .source_line = 443, .structural_status = .integrated },
        structural.Member{ .id = "VideoColorSpace/operation/toJSON/3da79492b921224a8e62b1d1", .name = "toJSON", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"toJSON\",\"static\":false,\"special\":[],\"type\":\"VideoColorSpaceInit\",\"returnType\":\"VideoColorSpaceInit\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/VideoColorSpaceInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "VideoColorSpaceInit", .name = "VideoColorSpaceInit", .nullable = false }, .return_type = .{ .id = "webref/dictionary/VideoColorSpaceInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "VideoColorSpaceInit", .name = "VideoColorSpaceInit", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 450, .structural_status = .integrated }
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
