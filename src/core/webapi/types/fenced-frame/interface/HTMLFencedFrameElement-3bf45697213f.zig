// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: fenced-frame.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/HTMLFencedFrameElement",
    .name = "HTMLFencedFrameElement",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "fenced-frame.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "HTMLElement",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "HTMLFencedFrameElement/attribute/allow/cf712a19fe4ad8d1f54b681b", .name = "allow", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"allow\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fenced-frame.idl", .source_line = 14, .structural_status = .integrated },
        structural.Member{ .id = "HTMLFencedFrameElement/attribute/config/dfe60ca81fa56e1afe7357fb", .name = "config", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"config\",\"static\":false,\"special\":[],\"type\":\"FencedFrameConfig?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/FencedFrameConfig", .kind = .interface, .native_kind = .reference, .idl = "FencedFrameConfig", .name = "FencedFrameConfig", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fenced-frame.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "HTMLFencedFrameElement/attribute/height/68570ad5534baac206553bbb", .name = "height", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"height\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fenced-frame.idl", .source_line = 12, .structural_status = .integrated },
        structural.Member{ .id = "HTMLFencedFrameElement/attribute/sandbox/3494ef4bfa3f71a3e860dab6", .name = "sandbox", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"sandbox\",\"static\":false,\"special\":[],\"type\":\"DOMTokenList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DOMTokenList", .kind = .interface, .native_kind = .reference, .idl = "DOMTokenList", .name = "DOMTokenList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fenced-frame.idl", .source_line = 13, .structural_status = .integrated },
        structural.Member{ .id = "HTMLFencedFrameElement/attribute/width/983fbe38e91fa21974da60e7", .name = "width", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"width\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fenced-frame.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "HTMLFencedFrameElement/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fenced-frame.idl", .source_line = 8, .structural_status = .integrated }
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
