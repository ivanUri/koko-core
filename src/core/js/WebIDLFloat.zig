//! Explicit WebIDL float/double conversions. V8 supplies ECMAScript ToNumber;
//! the algorithm itself is koko-idl's.
//! https://webidl.spec.whatwg.org/#es-float
const idl = @import("koko_idl");

pub fn fromNumber(comptime T: type, value: f64, comptime restricted: bool) error{TypeError}!T {
    return idl.conversion.floating(T, value, restricted) catch error.TypeError;
}

// Distinct native argument wrappers let the binding declare the exact IDL
// conversion without changing legacy f32/f64 users, dictionaries, or returns.
pub fn Argument(comptime T: type, comptime restricted: bool) type {
    return struct {
        value: T,

        pub const is_restricted = restricted;

        pub fn fromValue(value: anytype) !@This() {
            return .{ .value = try fromNumber(T, try value.toF64(), restricted) };
        }
    };
}

pub const Float = Argument(f32, true);
pub const Double = Argument(f64, true);
pub const UnrestrictedFloat = Argument(f32, false);
pub const UnrestrictedDouble = Argument(f64, false);

pub fn isArgument(comptime T: type) bool {
    return T == Float or T == Double or T == UnrestrictedFloat or T == UnrestrictedDouble;
}
