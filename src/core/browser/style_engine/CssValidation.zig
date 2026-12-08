const Slice = extern struct {
    ptr: [*]const u8,
    len: usize,
};
extern fn koko_css_supports(property: Slice, value: Slice, has_value: u8) u8;

pub fn supports(property: []const u8, value: ?[]const u8) bool {
    const v = value orelse "";
    return koko_css_supports(.{ .ptr = property.ptr, .len = property.len }, .{ .ptr = v.ptr, .len = v.len }, @intFromBool(value != null)) == 1;
}
