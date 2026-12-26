// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: dom.idl:112
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/DocumentOrShadowRoot",
    .name = "DocumentOrShadowRoot",
    .kind = .interface_mixin,
    .specification = "DOM",
    .source_file = "dom.idl",
    .source_line = 112,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "interface-mixin/DocumentOrShadowRoot/attribute/activeElement/871e5f9cedc4c74a3d5ae6da", .name = "activeElement", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"activeElement\",\"static\":false,\"special\":[],\"type\":\"Element?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Element", .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 106, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/DocumentOrShadowRoot/attribute/adoptedStyleSheets/618032210662fb8ddafa4cf2", .name = "adoptedStyleSheets", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"adoptedStyleSheets\",\"static\":false,\"special\":[],\"type\":\"ObservableArray<CSSStyleSheet>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/ObservableArray", .kind = .generic, .native_kind = .sequence, .idl = "ObservableArray", .name = "ObservableArray", .nullable = false, .children = &.{ .{ .id = "webref/interface/CSSStyleSheet", .kind = .interface, .native_kind = .reference, .idl = "CSSStyleSheet", .name = "CSSStyleSheet", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "cssom.idl", .source_line = 59, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/DocumentOrShadowRoot/attribute/customElementRegistry/bd01ce5730bbffa5f5ec71f5", .name = "customElementRegistry", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"customElementRegistry\",\"static\":false,\"special\":[],\"type\":\"CustomElementRegistry?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CustomElementRegistry", .kind = .interface, .native_kind = .reference, .idl = "CustomElementRegistry", .name = "CustomElementRegistry", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 113, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/DocumentOrShadowRoot/attribute/fullscreenElement/45bce7b74664c9734c9e3978", .name = "fullscreenElement", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"fullscreenElement\",\"static\":false,\"special\":[],\"type\":\"Element?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Element", .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fullscreen.idl", .source_line = 40, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/DocumentOrShadowRoot/attribute/pictureInPictureElement/1de58ab1241c63f3537eb50a", .name = "pictureInPictureElement", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"pictureInPictureElement\",\"static\":false,\"special\":[],\"type\":\"Element?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Element", .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "picture-in-picture.idl", .source_line = 22, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/DocumentOrShadowRoot/attribute/pointerLockElement/9dcacc9a91c7d75e902e83e4", .name = "pointerLockElement", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"pointerLockElement\",\"static\":false,\"special\":[],\"type\":\"Element?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Element", .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "pointerlock.idl", .source_line = 21, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/DocumentOrShadowRoot/attribute/styleSheets/01ace3ba40dbb362dacfee7f", .name = "styleSheets", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"styleSheets\",\"static\":false,\"special\":[],\"type\":\"StyleSheetList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/StyleSheetList", .kind = .interface, .native_kind = .reference, .idl = "StyleSheetList", .name = "StyleSheetList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "cssom.idl", .source_line = 58, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/DocumentOrShadowRoot/operation/getAnimations/d607ef581879a65f825c7957", .name = "getAnimations", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getAnimations\",\"static\":false,\"special\":[],\"type\":\"sequence<Animation>\",\"returnType\":\"sequence<Animation>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/Animation", .kind = .interface, .native_kind = .reference, .idl = "Animation", .name = "Animation", .nullable = false } } }, .return_type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/Animation", .kind = .interface, .native_kind = .reference, .idl = "Animation", .name = "Animation", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "web-animations.idl", .source_line = 156, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface_mixin,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
