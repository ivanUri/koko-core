// Legacy capture schema retained for loading existing browser profile files.
// Captured probe geometry is diagnostic data, never a DOM layout result.
pub const Rect = struct {
    x: f64,
    y: f64,
    width: f64,
    height: f64,
};

pub const EmojiDim = struct {
    w: f64,
    h: f64,
};
