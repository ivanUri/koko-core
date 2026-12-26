// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/media-capabilities/MediaCapabilities.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "MediaCapabilities";
pub const definition_id = "webref/interface/MediaCapabilities";
pub const missing_members = &.{
    structural.Member{ .id = "MediaCapabilities/operation/decodingInfo/f01a2e1c389dbf3e2b73c91e", .name = "decodingInfo", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"decodingInfo\",\"static\":false,\"special\":[],\"type\":\"Promise<MediaCapabilitiesDecodingInfo>\",\"returnType\":\"Promise<MediaCapabilitiesDecodingInfo>\",\"arguments\":[{\"type\":\"MediaDecodingConfiguration\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "Promise<MediaCapabilitiesDecodingInfo>" }, .return_type = .{ .kind = .unknown, .idl = "Promise<MediaCapabilitiesDecodingInfo>" }, .source_file = "media-capabilities.idl", .source_line = 113, .structural_status = .integrated },
    structural.Member{ .id = "MediaCapabilities/operation/encodingInfo/262dc14c32669567fc790070", .name = "encodingInfo", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"encodingInfo\",\"static\":false,\"special\":[],\"type\":\"Promise<MediaCapabilitiesEncodingInfo>\",\"returnType\":\"Promise<MediaCapabilitiesEncodingInfo>\",\"arguments\":[{\"type\":\"MediaEncodingConfiguration\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "Promise<MediaCapabilitiesEncodingInfo>" }, .return_type = .{ .kind = .unknown, .idl = "Promise<MediaCapabilitiesEncodingInfo>" }, .source_file = "media-capabilities.idl", .source_line = 115, .structural_status = .integrated },
};
