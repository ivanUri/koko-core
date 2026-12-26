//! Shared implementation-state vocabulary for the Web API skeleton.
//!
//! Status is intentionally independent from runtime behavior. A declaration
//! can be structurally present while still being a stub, and only explicit
//! evidence may move it to `verified`.

const std = @import("std");

pub const ImplementationStatus = enum {
    stub,
    partial,
    implemented,
    verified,
    out_of_scope,

    pub fn asString(self: ImplementationStatus) []const u8 {
        return @tagName(self);
    }

    pub fn fromString(value: []const u8) ?ImplementationStatus {
        inline for (std.meta.fields(ImplementationStatus)) |field| {
            if (std.mem.eql(u8, value, field.name)) return @fromBackingInt(@intCast(field.value));
        }
        return null;
    }
};

/// Structural state is independent from behavior. A declaration can be fully
/// represented and typed while its implementation remains a stub.
pub const StructuralStatus = enum {
    missing,
    declared,
    typed,
    integrated,

    pub fn asString(self: StructuralStatus) []const u8 {
        return @tagName(self);
    }
};

pub const OwnershipKind = enum {
    handwritten,
    generated,
    metadata,
};

pub const ComponentStatus = struct {
    id: []const u8,
    status: ImplementationStatus,
    owner: ?[]const u8 = null,
    owner_kind: OwnershipKind = .metadata,
    missing_implementation: []const []const u8 = &.{},
    dependencies: []const []const u8 = &.{},
    structural_status: StructuralStatus = .missing,
};
