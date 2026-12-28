//! Opt-in WebIDL dictionary argument conversion.
//! https://webidl.spec.whatwg.org/#es-dictionary
//! Each group represents one dictionary in the inheritance chain, base first.
//! Groups are explicitly sorted and validated at comptime; Get is performed
//! once per member, including inherited properties. No enumeration or HasProperty.
//! Supports boolean, double, borrowed any, DOMString, explicit sequences/unions,
//! and reviewed dictionary-member wrappers.
//! Persistent handles and nullable members need separate policies.
const std = @import("std");
const js = @import("js.zig");

pub fn Argument(comptime T: type, comptime groups: []const []const []const u8) type {
    const info = @typeInfo(T).@"struct";
    comptime {
        var seen: usize = 0;
        for (groups, 0..) |group, gi| {
            for (group, 0..) |name, ni| {
                if (!@hasField(T, name)) @compileError("Unknown WebIDL dictionary field: " ++ name);
                if (ni != 0 and std.mem.order(u8, group[ni - 1], name) != .lt)
                    @compileError("WebIDL dictionary group must be sorted and unique");
                for (groups[0..gi]) |prior| {
                    for (prior) |other| {
                        if (std.mem.eql(u8, name, other)) @compileError("Duplicate inherited dictionary field: " ++ name);
                    }
                }
                seen += 1;
            }
        }
        if (seen != info.field_names.len) @compileError("Every native dictionary field must appear in the IDL order");
        for (info.field_types) |P| {
            const Field = if (@typeInfo(P) == .optional) @typeInfo(P).optional.child else P;
            if (Field != bool and Field != f64 and Field != js.Value and Field != js.Wtf8String and !js.WebIDLSequence.isArgument(Field) and !js.WebIDLUnion.isArgument(Field) and !(@typeInfo(Field) == .@"struct" and @hasDecl(Field, "webidl_dictionary_member")))
                @compileError("Unsupported WebIDL dictionary member; review conversion and ownership first");
        }
    }
    return struct {
        value: T,

        pub const webidl_dictionary_argument = true;

        pub fn fromValue(input: js.Value) !@This() {
            const object: ?js.Object = if (input.isNullOrUndefined())
                null
            else if (input.isObject())
                input.toObject()
            else
                return error.TypeError;

            var result: T = undefined;
            inline for (groups) |group| {
                inline for (group) |name| {
                    const index = comptime indexOfField(T, name);
                    const P = info.field_types[index];
                    const property: ?js.Value = if (object) |obj| try obj.get(name) else null;
                    if (property != null and !property.?.isUndefined()) {
                        const val = property.?;
                        // Optional native fields encode member absence; explicit
                        // null still goes through the non-nullable IDL conversion.
                        const Child = if (@typeInfo(P) == .optional) @typeInfo(P).optional.child else P;
                        if (Child == bool) {
                            @field(result, name) = val.toBool();
                        } else if (Child == f64) {
                            @field(result, name) = try val.toF64();
                        } else if (Child == js.Value) {
                            @field(result, name) = val;
                        } else if (Child == js.Wtf8String) {
                            @field(result, name) = .{ .value = try js.WebIDLString.domString(val) };
                        } else {
                            @field(result, name) = try Child.fromValue(val);
                        }
                    } else {
                        @field(result, name) = info.field_attrs[index].defaultValue(P) orelse return error.TypeError;
                    }
                }
            }
            return .{ .value = result };
        }
    };
}

fn indexOfField(comptime T: type, comptime name: []const u8) usize {
    inline for (@typeInfo(T).@"struct".field_names, 0..) |field, i| {
        if (comptime std.mem.eql(u8, name, field)) return i;
    }
    unreachable;
}

pub fn isArgument(comptime T: type) bool {
    return @typeInfo(T) == .@"struct" and @hasDecl(T, "webidl_dictionary_argument");
}
