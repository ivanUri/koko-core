// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// Shared typed representation for every pinned WebIDL definition and member.

pub const DefinitionKind = enum { interface, callback_interface, namespace, interface_mixin, dictionary, @"enum", typedef, callback };
pub const MemberKind = enum { attribute, operation, special_operation, constant, constructor, maplike, setlike, iterable, async_iterable, dictionary_member, stringifier, getter, setter, deleter, legacycaller };
pub const TypeKind = enum { none, builtin, interface, callback_interface, dictionary, @"enum", typedef, callback, generic, @"union", external };
pub const NativeKind = enum { void, boolean, i8, u8, i16, u16, i32, u32, i64, u64, f32, f64, bigint, string, symbol, object, any, reference, sequence, record, promise, @"union", dictionary, callback, enumeration, typedef, typed_array };
pub const ImplementationStatus = enum { stub, partial, implemented, verified, out_of_scope };
pub const StructuralStatus = enum { missing, declared, typed, integrated };

pub const TypeDescriptor = struct {
    id: []const u8 = "type:none",
    kind: TypeKind,
    native_kind: NativeKind = .reference,
    idl: []const u8 = "",
    name: []const u8 = "",
    nullable: bool = false,
    children: []const TypeDescriptor = &.{},
    target: ?*const TypeDescriptor = null,
};

pub const Argument = struct {
    name: []const u8,
    type: TypeDescriptor,
    optional: bool = false,
    variadic: bool = false,
    default_value: []const u8 = "",
    extended_attributes_json: []const u8 = "[]",
};

pub const Member = struct {
    id: []const u8,
    name: []const u8,
    kind: MemberKind,
    signature: []const u8,
    static: bool = false,
    readonly: bool = false,
    required: bool = false,
    variadic: bool = false,
    type: TypeDescriptor = .{ .kind = .none },
    return_type: TypeDescriptor = .{ .kind = .none },
    arguments: []const Argument = &.{},
    default_value: []const u8 = "",
    source_file: []const u8 = "",
    source_line: u32 = 0,
    structural_status: StructuralStatus = .missing,
};

pub const Definition = struct {
    id: []const u8,
    name: []const u8,
    kind: DefinitionKind,
    specification: []const u8,
    source_file: []const u8,
    source_line: u32,
    partial: bool = false,
    applicable: ?bool = null,
    exposure_contexts: []const []const u8 = &.{},
    secure_context: bool = false,
    inheritance: ?[]const u8 = null,
    type: TypeDescriptor = .{ .kind = .none },
    values: []const []const u8 = &.{},
    members: []const Member = &.{},
    owner: ?[]const u8 = null,
    owner_kind: enum { handwritten, generated } = .generated,
    structural_status: StructuralStatus = .missing,
    implementation_status: ImplementationStatus = .stub,
};

pub const NativeSkeletonKind = DefinitionKind;
pub const NativeSkeleton = struct {
    id: []const u8,
    name: []const u8,
    kind: NativeSkeletonKind,
    definition: *const Definition,
    members: []const Member,
    values: []const []const u8,
    type: TypeDescriptor,
};
