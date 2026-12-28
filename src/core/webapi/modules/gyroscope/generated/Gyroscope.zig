// Compatibility forwarding path. The runtime implementation lives outside
// generated/ so regeneration cannot replace core behavior with a stub.
const Implementation = @import("../Gyroscope.zig");

pub const JsApi = Implementation.JsApi;
