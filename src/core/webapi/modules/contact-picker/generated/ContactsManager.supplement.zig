// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/html/navigator_extras.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "ContactsManager";
pub const definition_id = "webref/interface/ContactsManager";
pub const missing_members = &.{
    structural.Member{ .id = "ContactsManager/operation/getProperties/daf66ad5aeff2610cd0ecf02", .name = "getProperties", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"getProperties\",\"static\":false,\"special\":[],\"type\":\"Promise<sequence<ContactProperty>>\",\"returnType\":\"Promise<sequence<ContactProperty>>\",\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "Promise<sequence<ContactProperty>>" }, .return_type = .{ .kind = .unknown, .idl = "Promise<sequence<ContactProperty>>" }, .source_file = "contact-picker.idl", .source_line = 42, .structural_status = .integrated },
    structural.Member{ .id = "ContactsManager/operation/select/9600cf6c626042245f2e14e2", .name = "select", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"select\",\"static\":false,\"special\":[],\"type\":\"Promise<sequence<ContactInfo>>\",\"returnType\":\"Promise<sequence<ContactInfo>>\",\"arguments\":[{\"type\":\"sequence<ContactProperty>\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"ContactsSelectOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "Promise<sequence<ContactInfo>>" }, .return_type = .{ .kind = .unknown, .idl = "Promise<sequence<ContactInfo>>" }, .source_file = "contact-picker.idl", .source_line = 43, .structural_status = .integrated },
};
