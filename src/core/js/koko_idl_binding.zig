//! Binding-only view of the pinned compiler ABI; no duplicate definitions.
const binding = @import("koko_idl").binding;

pub const AttributeDescriptor = binding.AttributeDescriptor;
pub const Binding = binding.Binding;
pub const CallbackDescriptor = binding.CallbackDescriptor;
pub const CallbackParameterDescriptor = binding.CallbackParameterDescriptor;
pub const ConstructorDescriptor = binding.ConstructorDescriptor;
pub const ConversionKind = binding.ConversionKind;
pub const Error = binding.Error;
pub const ExtendedAttribute = binding.ExtendedAttribute;
pub const Host = binding.Host;
pub const MethodDescriptor = binding.MethodDescriptor;
pub const NativeConstructor = binding.NativeConstructor;
pub const NativeGetter = binding.NativeGetter;
pub const NativeMethod = binding.NativeMethod;
pub const NativeSetter = binding.NativeSetter;
pub const NativeValue = binding.NativeValue;
pub const Parameter = binding.Parameter;
pub const TypeFieldDescriptor = binding.TypeFieldDescriptor;
pub const Value = binding.Value;
pub const ValueKind = binding.ValueKind;
pub const releaseNativeValue = binding.releaseNativeValue;
