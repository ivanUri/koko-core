//! Binding-only view of the standalone koko-idl package for generated code.
//!
//! Generated wrappers import this narrow module rather than the package root,
//! which keeps the compiler facade and executable ABI namespaces explicit.

const binding = @import("koko_idl").binding;

pub const Error = binding.Error;
pub const Value = binding.Value;
pub const ValueKind = binding.ValueKind;
pub const ConversionKind = binding.ConversionKind;
pub const NativeValue = binding.NativeValue;
pub const Parameter = binding.Parameter;
pub const Host = binding.Host;
pub const NativeConstructor = binding.NativeConstructor;
pub const NativeMethod = binding.NativeMethod;
pub const NativeGetter = binding.NativeGetter;
pub const NativeSetter = binding.NativeSetter;
pub const ConstructorDescriptor = binding.ConstructorDescriptor;
pub const MethodDescriptor = binding.MethodDescriptor;
pub const AttributeDescriptor = binding.AttributeDescriptor;
pub const Binding = binding.Binding;
pub const releaseNativeValue = binding.releaseNativeValue;
