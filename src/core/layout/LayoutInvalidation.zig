//! A frame-owned revision for derived layout data. Invalidation does not
//! walk the DOM, clear hash tables or rebuild the stylesheet store.
const std = @import("std");

pub const Revision = struct {
    value: u64 = 1,

    pub fn invalidate(self: *Revision) void {
        self.value +%= 1;
        if (self.value == 0) self.value = 1;
    }

    pub fn matches(self: Revision, cached: u64) bool {
        return self.value == cached;
    }
};

test "LayoutInvalidation: previous geometry revisions become stale" {
    var revision: Revision = .{};
    const saved = revision.value;
    try std.testing.expect(revision.matches(saved));
    revision.invalidate();
    try std.testing.expect(!revision.matches(saved));
    try std.testing.expect(revision.matches(revision.value));
}
