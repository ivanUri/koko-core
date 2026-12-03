//! Compatibility exports; implementation lives in modules/net.
const Impl = @import("../modules/net/ReferrerPolicy.zig");

pub const Policy = Impl.Policy;
pub const sanitizeReferrerUrl = Impl.sanitizeReferrerUrl;
pub const computeReferer = Impl.computeReferer;
