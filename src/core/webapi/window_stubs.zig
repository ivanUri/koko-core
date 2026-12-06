// Historical placeholder constructors were removed from the Page registry.
// Unsupported features must remain absent so feature detection is truthful.
// Retained as an empty inventory path for older compatibility tooling.
pub fn registerTypes() []const type {
    return &.{};
}
