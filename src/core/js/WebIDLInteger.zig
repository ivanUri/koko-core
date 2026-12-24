//! Opt-in WebIDL integer conversion. V8 implements ECMAScript ToNumber; the
//! algorithm itself is koko-idl's.
//! https://webidl.spec.whatwg.org/#es-integer-types
const idl = @import("koko_idl");

pub const Mode = idl.conversion.Mode;

pub fn fromNumber(comptime T: type, x: f64, comptime mode: Mode) error{TypeError}!T {
    return idl.conversion.integer(T, x, mode) catch error.TypeError;
}

// Only optional non-nullable IDL integers without an explicit default.
// Omitted/undefined uses the native optional default; JS null becomes zero.
pub fn fromValue(comptime T: type, value: anytype, comptime mode: Mode) !T {
    if (comptime @typeInfo(T) == .optional) {
        if (value.isUndefined()) return null;
        return try fromNumber(@typeInfo(T).optional.child, try value.toF64(), mode);
    } else {
        return fromNumber(T, try value.toF64(), mode);
    }
}
