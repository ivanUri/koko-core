// Legacy capture schema retained for compatibility with existing profile files.
// Captured geometry must not override the actual SVG document's geometry.
pub const BBox = struct {
    x: f64,
    y: f64,
    width: f64,
    height: f64,
};

pub const Extent = BBox;

pub const Baseline = struct {
    b_box: BBox = .{ .x = 0, .y = 0, .width = 0, .height = 0 },
    computed_text_length: f64 = 0,
    sub_string_length: f64 = 0,
    extent_of_char: Extent = .{ .x = 0, .y = 0, .width = 0, .height = 0 },
    per_emoji_computed_text_length: []const f64 = &.{},
    per_emoji_number_of_chars: []const i32 = &.{},
};
