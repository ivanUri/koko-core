// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as
// published by the Free Software Foundation, either version 3 of the
// License, or (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
// GNU Affero General Public License for more details.
//
// You should have received a copy of the GNU Affero General Public License
// along with this program.  If not, see <https://www.gnu.org/licenses/>.

const std = @import("std");

const FingerprintProfile = @import("../../../profile/types.zig");
const js = @import("../../../js/js.zig");
const Execution = js.Execution;
const Canvas = @import("../element/html/Canvas.zig");
const OffscreenCanvas = @import("OffscreenCanvas.zig");
const Frame = @import("../../../browser/Frame.zig");
pub fn registerTypes() []const type {
    return &.{
        WebGLRenderingContext,
        // Extension types should be runtime generated. We might want
        // to revisit this.
        Extension.Type.WEBGL_debug_renderer_info,
        Extension.Type.WEBGL_lose_context,
        Extension.Type.EXT_texture_filter_anisotropic,
        Extension.Type.WEBGL_draw_buffers,
        WebGLBuffer,
        WebGLShader,
        WebGLProgram,
        WebGLTexture,
        WebGLFramebuffer,
        WebGLRenderbuffer,
        WebGLUniformLocation,
    };
}

const WebGLRenderingContext = @This();

/// Reference to the parent canvas element, or null if created from OffscreenCanvas.
/// https://developer.mozilla.org/en-US/docs/Web/API/WebGLRenderingContext/canvas
_canvas: ?*Canvas = null,
/// Reference to the parent OffscreenCanvas element, or null if created from HTMLCanvasElement.
/// https://developer.mozilla.org/en-US/docs/Web/API/WebGLRenderingContext/canvas
_offscreen_canvas: ?*OffscreenCanvas = null,
_is_webgl2: bool = false,

pub const ARRAY_BUFFER: u64 = 0x8892;
pub const ELEMENT_ARRAY_BUFFER: u64 = 0x8893;
pub const STATIC_DRAW: u64 = 0x88E4;
pub const FLOAT: u64 = 0x1406;
pub const TRIANGLES: u64 = 0x0004;
pub const POINTS: u64 = 0x0000;
pub const LINES: u64 = 0x0001;
pub const COLOR_BUFFER_BIT: u64 = 0x4000;
pub const DEPTH_BUFFER_BIT: u64 = 0x0100;
pub const STENCIL_BUFFER_BIT: u64 = 0x0400;
pub const VERTEX_SHADER: u64 = 0x8B31;
pub const FRAGMENT_SHADER: u64 = 0x8B30;
pub const COMPILE_STATUS: u64 = 0x8B81;
pub const LINK_STATUS: u64 = 0x8B82;
pub const VERSION: u64 = 0x1F02;
pub const VENDOR: u64 = 0x1F00;
pub const RENDERER: u64 = 0x1F01;
pub const SHADING_LANGUAGE_VERSION: u64 = 0x8B8C;
pub const MAX_TEXTURE_SIZE: u64 = 0x0D33;
pub const MAX_CUBE_MAP_TEXTURE_SIZE: u64 = 0x851C;
pub const MAX_RENDERBUFFER_SIZE: u64 = 0x84E8;
pub const MAX_VIEWPORT_DIMS: u64 = 0x0D3A;
pub const MAX_VERTEX_ATTRIBS: u64 = 0x8869;
pub const MAX_VERTEX_UNIFORM_VECTORS: u64 = 0x8DFB;
pub const MAX_VARYING_VECTORS: u64 = 0x8DFC;
pub const MAX_COMBINED_TEXTURE_IMAGE_UNITS: u64 = 0x8B4D;
pub const MAX_VERTEX_TEXTURE_IMAGE_UNITS: u64 = 0x8B4C;
pub const MAX_TEXTURE_IMAGE_UNITS: u64 = 0x8872;
pub const MAX_FRAGMENT_UNIFORM_VECTORS: u64 = 0x8DFD;
pub const ALIASED_LINE_WIDTH_RANGE: u64 = 0x846E;
pub const ALIASED_POINT_SIZE_RANGE: u64 = 0x846D;
pub const RED_BITS: u64 = 0x0D52;
pub const GREEN_BITS: u64 = 0x0D53;
pub const BLUE_BITS: u64 = 0x0D54;
pub const ALPHA_BITS: u64 = 0x0D55;
pub const DEPTH_BITS: u64 = 0x0D56;
pub const STENCIL_BITS: u64 = 0x0D57;
pub const MAX_VERTEX_TEXTURE_IMAGE_UNITS_WEBGL: u64 = MAX_VERTEX_TEXTURE_IMAGE_UNITS;
pub const HIGH_FLOAT: u64 = 0x8DF2;
pub const MEDIUM_FLOAT: u64 = 0x8DF1;
pub const LOW_FLOAT: u64 = 0x8DF0;
pub const HIGH_INT: u64 = 0x8DF5;
pub const MEDIUM_INT: u64 = 0x8DF4;
pub const LOW_INT: u64 = 0x8DF3;
pub const STENCIL_VALUE_MASK: u64 = 0x0B93;
pub const STENCIL_WRITEMASK: u64 = 0x0B94;
pub const STENCIL_BACK_VALUE_MASK: u64 = 0x8CA4;
pub const STENCIL_BACK_WRITEMASK: u64 = 0x8CA5;
pub const SUBPIXEL_BITS: u64 = 0x0D50;
pub const MAX_3D_TEXTURE_SIZE: u64 = 0x8073;
pub const MAX_ELEMENTS_VERTICES: u64 = 0x80E8;
pub const MAX_ELEMENTS_INDICES: u64 = 0x80E9;
pub const MAX_TEXTURE_LOD_BIAS: u64 = 0x84FD;
pub const MAX_DRAW_BUFFERS: u64 = 0x8824;
pub const MAX_FRAGMENT_UNIFORM_COMPONENTS: u64 = 0x8B49;
pub const MAX_VERTEX_UNIFORM_COMPONENTS: u64 = 0x8B4A;
pub const MAX_ARRAY_TEXTURE_LAYERS: u64 = 0x88FF;
pub const MAX_PROGRAM_TEXEL_OFFSET: u64 = 0x8905;
pub const MAX_VARYING_COMPONENTS: u64 = 0x8B4B;
pub const MAX_TRANSFORM_FEEDBACK_SEPARATE_COMPONENTS: u64 = 0x8C80;
pub const MAX_TRANSFORM_FEEDBACK_INTERLEAVED_COMPONENTS: u64 = 0x8C8A;
pub const MAX_TRANSFORM_FEEDBACK_SEPARATE_ATTRIBS: u64 = 0x8C8B;
pub const MAX_COLOR_ATTACHMENTS: u64 = 0x8CDF;
pub const MAX_SAMPLES: u64 = 0x8D57;
pub const MAX_VERTEX_UNIFORM_BLOCKS: u64 = 0x8A2B;
pub const MAX_FRAGMENT_UNIFORM_BLOCKS: u64 = 0x8A2D;
pub const MAX_COMBINED_UNIFORM_BLOCKS: u64 = 0x8A2E;
pub const MAX_UNIFORM_BUFFER_BINDINGS: u64 = 0x8A2F;
pub const MAX_UNIFORM_BLOCK_SIZE: u64 = 0x8A30;
pub const MAX_COMBINED_VERTEX_UNIFORM_COMPONENTS: u64 = 0x8A31;
pub const MAX_COMBINED_FRAGMENT_UNIFORM_COMPONENTS: u64 = 0x8A33;
pub const MAX_VERTEX_OUTPUT_COMPONENTS: u64 = 0x9122;
pub const MAX_FRAGMENT_INPUT_COMPONENTS: u64 = 0x9125;
pub const MAX_SERVER_WAIT_TIMEOUT: u64 = 0x9111;
pub const MAX_ELEMENT_INDEX: u64 = 0x8D6A;
pub const MAX_CLIENT_WAIT_TIMEOUT_WEBGL: u64 = 0x9247;

// Pixel format / type constants used in readPixels
pub const RGBA: u64 = 0x1908;
pub const UNSIGNED_BYTE: u64 = 0x1401;

/// Empty extension object payload. Must be a struct (not `void`):
/// `zigValueToJs(void)` is JS `undefined`, so Fingerprint Pro marks every
/// void extension as unsupported → `anti_detect_browser` / high tamper ML.
/// An empty object is truthy and matches Chrome's "enabled extension" shape
/// for extensions that expose no methods/constants.
pub const EmptyWebGLExtension = struct {};

/// On Chrome and Safari, a call to `getSupportedExtensions` returns total of 39.
/// The reference for it lists lesser number of extensions:
/// https://developer.mozilla.org/en-US/docs/Web/API/WebGL_API/Using_Extensions#extension_list
pub const Extension = union(enum) {
    ANGLE_instanced_arrays: EmptyWebGLExtension,
    EXT_blend_minmax: EmptyWebGLExtension,
    EXT_clip_control: EmptyWebGLExtension,
    EXT_color_buffer_half_float: EmptyWebGLExtension,
    EXT_depth_clamp: EmptyWebGLExtension,
    EXT_disjoint_timer_query: EmptyWebGLExtension,
    EXT_float_blend: EmptyWebGLExtension,
    EXT_frag_depth: EmptyWebGLExtension,
    EXT_polygon_offset_clamp: EmptyWebGLExtension,
    EXT_shader_texture_lod: EmptyWebGLExtension,
    EXT_texture_compression_bptc: EmptyWebGLExtension,
    EXT_texture_compression_rgtc: EmptyWebGLExtension,
    EXT_texture_filter_anisotropic: *Type.EXT_texture_filter_anisotropic,
    EXT_texture_mirror_clamp_to_edge: EmptyWebGLExtension,
    EXT_sRGB: EmptyWebGLExtension,
    KHR_parallel_shader_compile: EmptyWebGLExtension,
    OES_element_index_uint: EmptyWebGLExtension,
    OES_fbo_render_mipmap: EmptyWebGLExtension,
    OES_standard_derivatives: EmptyWebGLExtension,
    OES_texture_float: EmptyWebGLExtension,
    OES_texture_float_linear: EmptyWebGLExtension,
    OES_texture_half_float: EmptyWebGLExtension,
    OES_texture_half_float_linear: EmptyWebGLExtension,
    OES_vertex_array_object: EmptyWebGLExtension,
    WEBGL_blend_func_extended: EmptyWebGLExtension,
    WEBGL_color_buffer_float: EmptyWebGLExtension,
    WEBGL_compressed_texture_astc: EmptyWebGLExtension,
    WEBGL_compressed_texture_etc: EmptyWebGLExtension,
    WEBGL_compressed_texture_etc1: EmptyWebGLExtension,
    WEBGL_compressed_texture_pvrtc: EmptyWebGLExtension,
    WEBGL_compressed_texture_s3tc: EmptyWebGLExtension,
    WEBGL_compressed_texture_s3tc_srgb: EmptyWebGLExtension,
    WEBGL_debug_renderer_info: *Type.WEBGL_debug_renderer_info,
    WEBGL_debug_shaders: EmptyWebGLExtension,
    WEBGL_depth_texture: EmptyWebGLExtension,
    WEBGL_draw_buffers: *Type.WEBGL_draw_buffers,
    WEBGL_lose_context: *Type.WEBGL_lose_context,
    WEBGL_multi_draw: EmptyWebGLExtension,
    WEBGL_polygon_mode: EmptyWebGLExtension,

    /// Reified enum type from the fields of this union.
    const Kind = blk: {
        const info = @typeInfo(Extension).@"union";
        const fields = info.field_names;
        const TagInt = std.math.IntFittingRange(0, if (fields.len == 0) 0 else fields.len - 1);
        var field_names: [fields.len][]const u8 = undefined;
        var field_values: [fields.len]TagInt = undefined;
        for (fields, 0..) |name, i| {
            field_names[i] = name;
            field_values[i] = @intCast(i);
        }

        break :blk @Enum(TagInt, .exhaustive, &field_names, &field_values);
    };

    /// Returns the `Extension.Kind` by its name.
    fn find(name: []const u8) ?Kind {
        // Just to make you really sad, this function has to be case-insensitive.
        // So here we copy what's being done in `std.meta.stringToEnum` but replace
        // the comparison function.
        const kvs = comptime build_kvs: {
            const T = Extension.Kind;
            const EnumKV = struct { []const u8, T };
            var kvs_array: [@typeInfo(T).@"enum".field_names.len]EnumKV = undefined;
            for (@typeInfo(T).@"enum".field_names, 0..) |enum_name, i| {
                kvs_array[i] = .{ enum_name, @field(T, enum_name) };
            }
            break :build_kvs kvs_array[0..];
        };
        const Map = std.StaticStringMapWithEql(Extension.Kind, std.static_string_map.eqlAsciiIgnoreCase);
        const map = Map.initComptime(kvs);
        return map.get(name);
    }

    /// Extension types.
    pub const Type = struct {
        pub const WEBGL_debug_renderer_info = struct {
            _: u8 = 0,
            pub const UNMASKED_VENDOR_WEBGL: u64 = 0x9245;
            pub const UNMASKED_RENDERER_WEBGL: u64 = 0x9246;

            pub const JsApi = struct {
                pub const bridge = js.Bridge(WEBGL_debug_renderer_info);

                pub const Meta = struct {
                    pub const name = "WEBGL_debug_renderer_info";

                    pub const prototype_chain = bridge.prototypeChain();
                    pub var class_id: bridge.ClassId = undefined;
                };

                pub const UNMASKED_VENDOR_WEBGL = bridge.property(WEBGL_debug_renderer_info.UNMASKED_VENDOR_WEBGL, .{ .template = false, .readonly = true });
                pub const UNMASKED_RENDERER_WEBGL = bridge.property(WEBGL_debug_renderer_info.UNMASKED_RENDERER_WEBGL, .{ .template = false, .readonly = true });
            };
        };

        pub const WEBGL_lose_context = struct {
            _: u8 = 0,
            pub fn loseContext(_: *const WEBGL_lose_context) void {}
            pub fn restoreContext(_: *const WEBGL_lose_context) void {}

            pub const JsApi = struct {
                pub const bridge = js.Bridge(WEBGL_lose_context);

                pub const Meta = struct {
                    pub const name = "WEBGL_lose_context";

                    pub const prototype_chain = bridge.prototypeChain();
                    pub var class_id: bridge.ClassId = undefined;
                };

                pub const loseContext = bridge.function(WEBGL_lose_context.loseContext, .{ .noop = true });
                pub const restoreContext = bridge.function(WEBGL_lose_context.restoreContext, .{ .noop = true });
            };
        };

        pub const EXT_texture_filter_anisotropic = struct {
            _: u8 = 0,
            /// GL_MAX_TEXTURE_MAX_ANISOTROPY_EXT
            pub const MAX_TEXTURE_MAX_ANISOTROPY_EXT: u64 = 0x84FF;
            /// GL_TEXTURE_MAX_ANISOTROPY_EXT
            pub const TEXTURE_MAX_ANISOTROPY_EXT: u64 = 0x84FE;

            pub const JsApi = struct {
                pub const bridge = js.Bridge(EXT_texture_filter_anisotropic);

                pub const Meta = struct {
                    pub const name = "EXT_texture_filter_anisotropic";
                    pub const prototype_chain = bridge.prototypeChain();
                    pub var class_id: bridge.ClassId = undefined;
                };

                pub const MAX_TEXTURE_MAX_ANISOTROPY_EXT = bridge.property(EXT_texture_filter_anisotropic.MAX_TEXTURE_MAX_ANISOTROPY_EXT, .{ .template = false, .readonly = true });
                pub const TEXTURE_MAX_ANISOTROPY_EXT = bridge.property(EXT_texture_filter_anisotropic.TEXTURE_MAX_ANISOTROPY_EXT, .{ .template = false, .readonly = true });
            };
        };

        pub const WEBGL_draw_buffers = struct {
            _: u8 = 0,
            /// GL_MAX_DRAW_BUFFERS_WEBGL
            pub const MAX_DRAW_BUFFERS_WEBGL: u64 = 0x8824;
            /// GL_DRAW_BUFFER0_WEBGL .. DRAW_BUFFER15_WEBGL
            pub const DRAW_BUFFER0_WEBGL: u64 = 0x8825;
            pub const DRAW_BUFFER1_WEBGL: u64 = 0x8826;
            pub const COLOR_ATTACHMENT0_WEBGL: u64 = 0x8CE0;

            pub const JsApi = struct {
                pub const bridge = js.Bridge(WEBGL_draw_buffers);

                pub const Meta = struct {
                    pub const name = "WEBGL_draw_buffers";
                    pub const prototype_chain = bridge.prototypeChain();
                    pub var class_id: bridge.ClassId = undefined;
                };

                pub const MAX_DRAW_BUFFERS_WEBGL = bridge.property(WEBGL_draw_buffers.MAX_DRAW_BUFFERS_WEBGL, .{ .template = false, .readonly = true });
                pub const DRAW_BUFFER0_WEBGL = bridge.property(WEBGL_draw_buffers.DRAW_BUFFER0_WEBGL, .{ .template = false, .readonly = true });
                pub const DRAW_BUFFER1_WEBGL = bridge.property(WEBGL_draw_buffers.DRAW_BUFFER1_WEBGL, .{ .template = false, .readonly = true });
                pub const COLOR_ATTACHMENT0_WEBGL = bridge.property(WEBGL_draw_buffers.COLOR_ATTACHMENT0_WEBGL, .{ .template = false, .readonly = true });

                // Generated by compatibility/bindings/fill.mjs from the pinned WebIDL.
                pub const COLOR_ATTACHMENT1_WEBGL = bridge.property(0x8CE1, .{ .template = true });
                pub const COLOR_ATTACHMENT10_WEBGL = bridge.property(0x8CEA, .{ .template = true });
                pub const COLOR_ATTACHMENT11_WEBGL = bridge.property(0x8CEB, .{ .template = true });
                pub const COLOR_ATTACHMENT12_WEBGL = bridge.property(0x8CEC, .{ .template = true });
                pub const COLOR_ATTACHMENT13_WEBGL = bridge.property(0x8CED, .{ .template = true });
                pub const COLOR_ATTACHMENT14_WEBGL = bridge.property(0x8CEE, .{ .template = true });
                pub const COLOR_ATTACHMENT15_WEBGL = bridge.property(0x8CEF, .{ .template = true });
                pub const COLOR_ATTACHMENT2_WEBGL = bridge.property(0x8CE2, .{ .template = true });
                pub const COLOR_ATTACHMENT3_WEBGL = bridge.property(0x8CE3, .{ .template = true });
                pub const COLOR_ATTACHMENT4_WEBGL = bridge.property(0x8CE4, .{ .template = true });
                pub const COLOR_ATTACHMENT5_WEBGL = bridge.property(0x8CE5, .{ .template = true });
                pub const COLOR_ATTACHMENT6_WEBGL = bridge.property(0x8CE6, .{ .template = true });
                pub const COLOR_ATTACHMENT7_WEBGL = bridge.property(0x8CE7, .{ .template = true });
                pub const COLOR_ATTACHMENT8_WEBGL = bridge.property(0x8CE8, .{ .template = true });
                pub const COLOR_ATTACHMENT9_WEBGL = bridge.property(0x8CE9, .{ .template = true });
                pub const DRAW_BUFFER10_WEBGL = bridge.property(0x882F, .{ .template = true });
                pub const DRAW_BUFFER11_WEBGL = bridge.property(0x8830, .{ .template = true });
                pub const DRAW_BUFFER12_WEBGL = bridge.property(0x8831, .{ .template = true });
                pub const DRAW_BUFFER13_WEBGL = bridge.property(0x8832, .{ .template = true });
                pub const DRAW_BUFFER14_WEBGL = bridge.property(0x8833, .{ .template = true });
                pub const DRAW_BUFFER15_WEBGL = bridge.property(0x8834, .{ .template = true });
                pub const DRAW_BUFFER2_WEBGL = bridge.property(0x8827, .{ .template = true });
                pub const DRAW_BUFFER3_WEBGL = bridge.property(0x8828, .{ .template = true });
                pub const DRAW_BUFFER4_WEBGL = bridge.property(0x8829, .{ .template = true });
                pub const DRAW_BUFFER5_WEBGL = bridge.property(0x882A, .{ .template = true });
                pub const DRAW_BUFFER6_WEBGL = bridge.property(0x882B, .{ .template = true });
                pub const DRAW_BUFFER7_WEBGL = bridge.property(0x882C, .{ .template = true });
                pub const DRAW_BUFFER8_WEBGL = bridge.property(0x882D, .{ .template = true });
                pub const DRAW_BUFFER9_WEBGL = bridge.property(0x882E, .{ .template = true });
                pub const MAX_COLOR_ATTACHMENTS_WEBGL = bridge.property(0x8CDF, .{ .template = true });
            };
        };
    };
};

/// Returns the canvas element (or OffscreenCanvas) that created this context.
/// Returns null if the context was not created from a canvas.
/// https://developer.mozilla.org/en-US/docs/Web/API/WebGLRenderingContext/canvas
pub fn getCanvas(self: *const WebGLRenderingContext, frame: *Frame) js.Value {
    if (self._canvas) |canvas| {
        return frame.js.local.?.zigValueToJs(canvas, .{}) catch {
            return .{ .local = frame.js.local.?, .handle = frame.js.local.?.isolate.initUndefined() };
        };
    }
    if (self._offscreen_canvas) |offscreen| {
        return frame.js.local.?.zigValueToJs(offscreen, .{}) catch {
            return .{ .local = frame.js.local.?, .handle = frame.js.local.?.isolate.initUndefined() };
        };
    }
    return .{ .local = frame.js.local.?, .handle = frame.js.local.?.isolate.initUndefined() };
}

/// Returns the drawing buffer width (matches the canvas width attribute, default 300 or OffscreenCanvas width).
pub fn getDrawingBufferWidth(self: *const WebGLRenderingContext) u32 {
    if (self._canvas) |c| return c.getWidth();
    if (self._offscreen_canvas) |c| return c.getWidth();
    return 300;
}

/// Returns the drawing buffer height (matches the canvas height attribute, default 150 or OffscreenCanvas height).
pub fn getDrawingBufferHeight(self: *const WebGLRenderingContext) u32 {
    if (self._canvas) |c| return c.getHeight();
    if (self._offscreen_canvas) |c| return c.getHeight();
    return 150;
}

/// This actually takes "GLenum" which, in fact, is a fancy way to say number.
/// Return value also depends on what's being passed as `pname`; we don't really
/// support any though.
pub fn getParameter(self: *const WebGLRenderingContext, pname: u32, exec: *Execution) !js.Value {
    const local = exec.context.local orelse return error.NotHandled;
    if (exec.loadedProfile().mode == .antidetect) {
        const frame = switch (exec.context.global) {
            .frame => |f| f,
            else => null,
        };
        if (frame) |f| {
            const WebGLIntelligent = @import("../../../../runtime/profile/WebGLIntelligent.zig");
            // Probe capture is usually from a WebGL2 context (VERSION = "WebGL 2.0 …").
            // Applying those strings to getContext('webgl') is a classic FP contradiction:
            // WebGLRenderingContext reporting WebGL 2.0 → tamper / automation scores.
            // Skip VERSION / SHADING_LANGUAGE_VERSION for WebGL1 so identity profile
            // WebGL 1.0 strings apply; other probe params (limits, unmasked GPU) stay.
            const skip_probe_version_strings = !self._is_webgl2 and
                (pname == VERSION or pname == SHADING_LANGUAGE_VERSION);
            if (!skip_probe_version_strings) {
                if (try WebGLIntelligent.parameterJsValue(f, pname, local)) |value| {
                    return value;
                }
            }
        }
    }
    const profile = exec.identityProfile().webgl;
    switch (pname) {
        VERSION => {
            // WebGL2 identity profiles often only store WebGL1 version strings.
            // When probe params miss VERSION, still return Chrome-accurate WebGL2 text.
            if (self._is_webgl2 and !std.mem.startsWith(u8, profile.version, "WebGL 2")) {
                return (try local.zigValueToJs("WebGL 2.0 (OpenGL ES 3.0 Chromium)", .{}));
            }
            return (try local.zigValueToJs(profile.version, .{}));
        },
        VENDOR => return (try local.zigValueToJs(profile.vendor, .{})),
        RENDERER => return (try local.zigValueToJs(profile.renderer, .{})),
        SHADING_LANGUAGE_VERSION => {
            if (self._is_webgl2 and !std.mem.startsWith(u8, profile.shading_language_version, "WebGL GLSL ES 3")) {
                return (try local.zigValueToJs("WebGL GLSL ES 3.00 (OpenGL ES GLSL ES 3.0 Chromium)", .{}));
            }
            return (try local.zigValueToJs(profile.shading_language_version, .{}));
        },
        Extension.Type.WEBGL_debug_renderer_info.UNMASKED_VENDOR_WEBGL => return (try local.zigValueToJs(profile.unmasked_vendor, .{})),
        Extension.Type.WEBGL_debug_renderer_info.UNMASKED_RENDERER_WEBGL => return (try local.zigValueToJs(profile.unmasked_renderer, .{})),
        MAX_TEXTURE_SIZE => return (try local.zigValueToJs(profile.max_texture_size, .{})),
        MAX_CUBE_MAP_TEXTURE_SIZE => return (try local.zigValueToJs(profile.max_cube_map_texture_size, .{})),
        MAX_RENDERBUFFER_SIZE => return (try local.zigValueToJs(profile.max_renderbuffer_size, .{})),
        MAX_VERTEX_ATTRIBS => return (try local.zigValueToJs(profile.max_vertex_attribs, .{})),
        MAX_VERTEX_UNIFORM_VECTORS => return (try local.zigValueToJs(profile.max_vertex_uniform_vectors, .{})),
        MAX_VARYING_VECTORS => return (try local.zigValueToJs(profile.max_varying_vectors, .{})),
        MAX_COMBINED_TEXTURE_IMAGE_UNITS => return (try local.zigValueToJs(profile.max_combined_texture_image_units, .{})),
        MAX_VERTEX_TEXTURE_IMAGE_UNITS => return (try local.zigValueToJs(profile.max_vertex_texture_image_units, .{})),
        MAX_TEXTURE_IMAGE_UNITS => return (try local.zigValueToJs(profile.max_texture_image_units, .{})),
        MAX_FRAGMENT_UNIFORM_VECTORS => return (try local.zigValueToJs(profile.max_fragment_uniform_vectors, .{})),
        RED_BITS, GREEN_BITS, BLUE_BITS, ALPHA_BITS => return (try local.zigValueToJs(@as(u32, 8), .{})),
        DEPTH_BITS => return (try local.zigValueToJs(@as(u32, 24), .{})),
        STENCIL_BITS => return (try local.zigValueToJs(@as(u32, 0), .{})),
        ALIASED_LINE_WIDTH_RANGE => {
            const arr = local.createTypedArray(.float32, 2);
            fillTypedArray(.float32, arr, profile.aliased_line_width_range[0..]);
            return .{ .local = local, .handle = arr.handle };
        },
        ALIASED_POINT_SIZE_RANGE => {
            const arr = local.createTypedArray(.float32, 2);
            fillTypedArray(.float32, arr, profile.aliased_point_size_range[0..]);
            return .{ .local = local, .handle = arr.handle };
        },
        MAX_VIEWPORT_DIMS => {
            const arr = local.createTypedArray(.int32, 2);
            fillTypedArray(.int32, arr, profile.max_viewport_dims[0..]);
            return .{ .local = local, .handle = arr.handle };
        },
        Extension.Type.EXT_texture_filter_anisotropic.MAX_TEXTURE_MAX_ANISOTROPY_EXT => return (try local.zigValueToJs(profile.max_texture_max_anisotropy, .{})),
        Extension.Type.WEBGL_draw_buffers.MAX_DRAW_BUFFERS_WEBGL => return (try local.zigValueToJs(profile.max_draw_buffers, .{})),
        MAX_COLOR_ATTACHMENTS => return (try local.zigValueToJs(
            if (self._is_webgl2) profile.max_color_attachments_webgl2 else @as(u32, 0),
            .{},
        )),
        MAX_SAMPLES => return (try local.zigValueToJs(
            if (self._is_webgl2) profile.max_samples_webgl2 else @as(u32, 0),
            .{},
        )),
        MAX_3D_TEXTURE_SIZE => return (try local.zigValueToJs(
            if (self._is_webgl2) profile.max_3d_texture_size_webgl2 else @as(u32, 0),
            .{},
        )),
        MAX_ARRAY_TEXTURE_LAYERS => return (try local.zigValueToJs(
            if (self._is_webgl2) profile.max_array_texture_layers_webgl2 else @as(u32, 0),
            .{},
        )),
        // Do not invent DRAW_BUFFER*/OES_* getParameter values without Chrome capture —
        // wrong digests re-triggered Fingerprint Pro Virtual Machine (suspect 15→29).
        else => return (try local.zigValueToJs(@as(u32, 0), .{})),
    }
}

pub fn getShaderPrecisionFormat(_: *const WebGLRenderingContext, _: u32, precision_type: u32, exec: *Execution) !js.Value {
    const local = exec.context.local orelse return error.NotHandled;
    const obj = local.newObject();
    const is_float = precision_type == LOW_FLOAT or precision_type == MEDIUM_FLOAT or precision_type == HIGH_FLOAT;
    _ = try obj.set("rangeMin", if (is_float) @as(i32, 127) else @as(i32, 31), .{});
    _ = try obj.set("rangeMax", if (is_float) @as(i32, 127) else @as(i32, 30), .{});
    _ = try obj.set("precision", if (is_float) @as(i32, 23) else @as(i32, 0), .{});
    return obj.toValue();
}

pub fn readPixels(self: *const WebGLRenderingContext, x: i32, y: i32, width: i32, height: i32, _: u32, _: u32, pixels: js.Value, exec: *Execution) !void {
    if (!pixels.isTypedArray()) return;
    const safe_width: usize = @intCast(@max(width, 0));
    const safe_height: usize = @intCast(@max(height, 0));
    const count = safe_width * safe_height * 4;
    if (pixels.toZig(js.TypedArray(u8))) |arr| {
        const out = @constCast(arr.values[0..@min(arr.values.len, count)]);
        const WebGLIntelligent = @import("../../../../runtime/profile/WebGLIntelligent.zig");
        if (exec.loadedProfile().mode == .antidetect) {
            const frame = switch (exec.context.global) {
                .frame => |f| f,
                else => null,
            };
            if (frame) |f| {
                if (WebGLIntelligent.readPixelsBaseline(f, self, x, y, width, height)) |bl| {
                    const n = @min(out.len, bl.len);
                    @memcpy(out[0..n], bl[0..n]);
                    return;
                }
            }
        }
        for (0..out.len / 4) |i| {
            const px = i % safe_width;
            const py = i / safe_width;
            const base = i * 4;
            out[base + 0] = @intCast((px * 31 + @as(usize, @intCast(@max(x, 0))) * 17 + 41) & 0xff);
            out[base + 1] = @intCast((py * 47 + @as(usize, @intCast(@max(y, 0))) * 13 + 73) & 0xff);
            out[base + 2] = @intCast(((px ^ py) * 19 + 109) & 0xff);
            out[base + 3] = 255;
        }
    } else |_| {}
}

fn fillTypedArray(comptime kind: js.ArrayType, arr: js.ArrayBufferRef(kind), values: anytype) void {
    const v8 = js.v8;
    const T = switch (kind) {
        .int8 => i8,
        .uint8, .uint8_clamped => u8,
        .int16 => i16,
        .uint16 => u16,
        .int32 => i32,
        .uint32 => u32,
        .float16 => f16,
        .float32 => f32,
        .float64 => f64,
    };
    const view: *const v8.ArrayBufferView = @ptrCast(arr.handle);
    const byte_len = v8.v8__ArrayBufferView__ByteLength(view);
    const byte_offset = v8.v8__ArrayBufferView__ByteOffset(view);
    const array_buffer = v8.v8__ArrayBufferView__Buffer(view) orelse return;
    const backing_store_ptr = v8.v8__ArrayBuffer__GetBackingStore(array_buffer);
    const backing_store_handle = v8.std__shared_ptr__v8__BackingStore__get(&backing_store_ptr) orelse return;
    const data: [*]T = @ptrCast(@alignCast(v8.v8__BackingStore__Data(backing_store_handle)));
    const base = data + byte_offset / @sizeOf(T);
    const n = @min(values.len, byte_len / @sizeOf(T));
    for (values[0..n], 0..) |value, i| {
        base[i] = @as(T, value);
    }
}

pub fn getContextAttributes(_: *const WebGLRenderingContext) ContextAttributes {
    return .{};
}

pub fn isContextLost(_: *const WebGLRenderingContext) bool {
    return false;
}

pub fn getShaderParameter(_: *const WebGLRenderingContext, _: *const WebGLShader, pname: u32) bool {
    return pname == COMPILE_STATUS;
}

pub fn getProgramParameter(_: *const WebGLRenderingContext, _: *const WebGLProgram, pname: u32) bool {
    return pname == LINK_STATUS;
}

pub fn getShaderInfoLog(_: *const WebGLRenderingContext, _: *const WebGLShader) []const u8 {
    return "";
}

pub fn getProgramInfoLog(_: *const WebGLRenderingContext, _: *const WebGLProgram) []const u8 {
    return "";
}

pub fn getError(_: *const WebGLRenderingContext) u32 {
    return 0;
}

pub fn createBuffer(_: *const WebGLRenderingContext, exec: *Execution) !*WebGLBuffer {
    return exec._factory.create(WebGLBuffer{});
}

pub fn createShader(_: *const WebGLRenderingContext, _: u32, exec: *Execution) !*WebGLShader {
    return exec._factory.create(WebGLShader{});
}

pub fn createProgram(_: *const WebGLRenderingContext, exec: *Execution) !*WebGLProgram {
    return exec._factory.create(WebGLProgram{});
}

pub fn createTexture(_: *const WebGLRenderingContext, exec: *Execution) !*WebGLTexture {
    return exec._factory.create(WebGLTexture{});
}

pub fn createFramebuffer(_: *const WebGLRenderingContext, exec: *Execution) !*WebGLFramebuffer {
    return exec._factory.create(WebGLFramebuffer{});
}

pub fn createRenderbuffer(_: *const WebGLRenderingContext, exec: *Execution) !*WebGLRenderbuffer {
    return exec._factory.create(WebGLRenderbuffer{});
}

pub fn getUniformLocation(_: *const WebGLRenderingContext, _: *const WebGLProgram, _: []const u8, exec: *Execution) !*WebGLUniformLocation {
    return exec._factory.create(WebGLUniformLocation{});
}

/// Returns the location of an attribute variable in a given WebGLProgram.
/// Per the WebGL spec, returns -1 if the name does not correspond to an active attribute.
/// Since rendering is a no-op stub, we always return -1 (no active attributes).
pub fn getAttribLocation(_: *const WebGLRenderingContext, _: *const WebGLProgram, _: []const u8) i32 {
    return -1;
}

pub fn noop(_: *const WebGLRenderingContext) void {}

/// Enables a WebGL extension.
pub fn getExtension(_: *const WebGLRenderingContext, name: []const u8, exec: *Execution) !?Extension {
    const tag = Extension.find(name) orelse return null;

    return switch (tag) {
        .WEBGL_debug_renderer_info => {
            const info = try exec._factory.create(Extension.Type.WEBGL_debug_renderer_info{});
            return .{ .WEBGL_debug_renderer_info = info };
        },
        .WEBGL_lose_context => {
            const ctx = try exec._factory.create(Extension.Type.WEBGL_lose_context{});
            return .{ .WEBGL_lose_context = ctx };
        },
        .EXT_texture_filter_anisotropic => {
            const ext = try exec._factory.create(Extension.Type.EXT_texture_filter_anisotropic{});
            return .{ .EXT_texture_filter_anisotropic = ext };
        },
        .WEBGL_draw_buffers => {
            const ext = try exec._factory.create(Extension.Type.WEBGL_draw_buffers{});
            return .{ .WEBGL_draw_buffers = ext };
        },
        // Empty object (not undefined) so getExtension is truthy for all supported names.
        // Keep OES_* as EmptyWebGLExtension until params match Chrome Metal capture.
        inline else => |comptime_enum| @unionInit(Extension, @tagName(comptime_enum), .{}),
    };
}

/// Returns a list of all the supported WebGL extensions.
pub fn getSupportedExtensions(self: *const WebGLRenderingContext, exec: *Execution) []const []const u8 {
    const webgl = exec.identityProfile().webgl;
    if (self._is_webgl2 and webgl.extensions_webgl2.len > 0) return webgl.extensions_webgl2;
    return webgl.extensions;
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(WebGLRenderingContext);

    pub const Meta = struct {
        pub const name = "WebGLRenderingContext";

        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const getParameter = bridge.function(WebGLRenderingContext.getParameter, .{});
    pub const getContextAttributes = bridge.function(WebGLRenderingContext.getContextAttributes, .{});
    pub const isContextLost = bridge.function(WebGLRenderingContext.isContextLost, .{});
    pub const getShaderParameter = bridge.function(WebGLRenderingContext.getShaderParameter, .{});
    pub const getProgramParameter = bridge.function(WebGLRenderingContext.getProgramParameter, .{});
    pub const getShaderInfoLog = bridge.function(WebGLRenderingContext.getShaderInfoLog, .{});
    pub const getProgramInfoLog = bridge.function(WebGLRenderingContext.getProgramInfoLog, .{});
    pub const getError = bridge.function(WebGLRenderingContext.getError, .{});
    pub const getShaderPrecisionFormat = bridge.function(WebGLRenderingContext.getShaderPrecisionFormat, .{});
    pub const readPixels = bridge.function(WebGLRenderingContext.readPixels, .{});
    pub const createBuffer = bridge.function(WebGLRenderingContext.createBuffer, .{});
    pub const createShader = bridge.function(WebGLRenderingContext.createShader, .{});
    pub const createProgram = bridge.function(WebGLRenderingContext.createProgram, .{});
    pub const createTexture = bridge.function(WebGLRenderingContext.createTexture, .{});
    pub const createFramebuffer = bridge.function(WebGLRenderingContext.createFramebuffer, .{});
    pub const createRenderbuffer = bridge.function(WebGLRenderingContext.createRenderbuffer, .{});
    pub const getUniformLocation = bridge.function(WebGLRenderingContext.getUniformLocation, .{});
    pub const getAttribLocation = bridge.function(WebGLRenderingContext.getAttribLocation, .{});
    pub const uniform1f = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 2 });
    pub const uniform2f = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 3 });
    pub const uniform3f = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 4 });
    pub const uniform4f = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 5 });
    pub const uniform1i = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 2 });
    pub const uniform2i = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 3 });
    pub const uniform3i = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 4 });
    pub const uniform4i = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 5 });
    pub const uniform1fv = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 2 });
    pub const uniform2fv = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 2 });
    pub const uniform3fv = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 2 });
    pub const uniform4fv = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 2 });
    pub const uniform1iv = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 2 });
    pub const uniform2iv = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 2 });
    pub const uniform3iv = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 2 });
    pub const uniform4iv = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 2 });
    pub const uniformMatrix2fv = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 3 });
    pub const uniformMatrix3fv = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 3 });
    pub const uniformMatrix4fv = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 3 });
    pub const bindBuffer = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 2 });
    pub const bufferData = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 3 });
    pub const shaderSource = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 2 });
    pub const compileShader = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 1 });
    pub const attachShader = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 2 });
    pub const linkProgram = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 1 });
    pub const useProgram = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 1 });
    pub const viewport = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 4 });
    pub const clearColor = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 4 });
    pub const clear = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 1 });
    pub const bindTexture = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 2 });
    pub const texImage2D = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 6 });
    pub const texParameteri = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 3 });
    pub const activeTexture = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 1 });
    pub const enableVertexAttribArray = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 1 });
    pub const vertexAttribPointer = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 6 });
    pub const drawArrays = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 3 });
    pub const drawElements = bridge.function(WebGLRenderingContext.noop, .{ .noop = true, .length = 4 });
    pub const getExtension = bridge.function(WebGLRenderingContext.getExtension, .{});
    pub const getSupportedExtensions = bridge.function(WebGLRenderingContext.getSupportedExtensions, .{});

    pub const canvas = bridge.accessor(WebGLRenderingContext.getCanvas, null, .{});
    pub const drawingBufferWidth = bridge.accessor(WebGLRenderingContext.getDrawingBufferWidth, null, .{});
    pub const drawingBufferHeight = bridge.accessor(WebGLRenderingContext.getDrawingBufferHeight, null, .{});

    // CreepJS enumerates getParameter names via Object.getOwnPropertyNames(proto) — order must match Chrome WebGL2.
    pub const ALIASED_POINT_SIZE_RANGE = bridge.property(WebGLRenderingContext.ALIASED_POINT_SIZE_RANGE, .{ .template = false, .readonly = true });
    pub const ALIASED_LINE_WIDTH_RANGE = bridge.property(WebGLRenderingContext.ALIASED_LINE_WIDTH_RANGE, .{ .template = false, .readonly = true });
    pub const STENCIL_VALUE_MASK = bridge.property(WebGLRenderingContext.STENCIL_VALUE_MASK, .{ .template = false, .readonly = true });
    pub const STENCIL_WRITEMASK = bridge.property(WebGLRenderingContext.STENCIL_WRITEMASK, .{ .template = false, .readonly = true });
    pub const STENCIL_BACK_VALUE_MASK = bridge.property(WebGLRenderingContext.STENCIL_BACK_VALUE_MASK, .{ .template = false, .readonly = true });
    pub const STENCIL_BACK_WRITEMASK = bridge.property(WebGLRenderingContext.STENCIL_BACK_WRITEMASK, .{ .template = false, .readonly = true });
    pub const MAX_TEXTURE_SIZE = bridge.property(WebGLRenderingContext.MAX_TEXTURE_SIZE, .{ .template = false, .readonly = true });
    pub const MAX_VIEWPORT_DIMS = bridge.property(WebGLRenderingContext.MAX_VIEWPORT_DIMS, .{ .template = false, .readonly = true });
    pub const SUBPIXEL_BITS = bridge.property(WebGLRenderingContext.SUBPIXEL_BITS, .{ .template = false, .readonly = true });
    pub const MAX_VERTEX_ATTRIBS = bridge.property(WebGLRenderingContext.MAX_VERTEX_ATTRIBS, .{ .template = false, .readonly = true });
    pub const MAX_VERTEX_UNIFORM_VECTORS = bridge.property(WebGLRenderingContext.MAX_VERTEX_UNIFORM_VECTORS, .{ .template = false, .readonly = true });
    pub const MAX_VARYING_VECTORS = bridge.property(WebGLRenderingContext.MAX_VARYING_VECTORS, .{ .template = false, .readonly = true });
    pub const MAX_COMBINED_TEXTURE_IMAGE_UNITS = bridge.property(WebGLRenderingContext.MAX_COMBINED_TEXTURE_IMAGE_UNITS, .{ .template = false, .readonly = true });
    pub const MAX_VERTEX_TEXTURE_IMAGE_UNITS = bridge.property(WebGLRenderingContext.MAX_VERTEX_TEXTURE_IMAGE_UNITS, .{ .template = false, .readonly = true });
    pub const MAX_TEXTURE_IMAGE_UNITS = bridge.property(WebGLRenderingContext.MAX_TEXTURE_IMAGE_UNITS, .{ .template = false, .readonly = true });
    pub const MAX_FRAGMENT_UNIFORM_VECTORS = bridge.property(WebGLRenderingContext.MAX_FRAGMENT_UNIFORM_VECTORS, .{ .template = false, .readonly = true });
    pub const SHADING_LANGUAGE_VERSION = bridge.property(WebGLRenderingContext.SHADING_LANGUAGE_VERSION, .{ .template = false, .readonly = true });
    pub const VENDOR = bridge.property(WebGLRenderingContext.VENDOR, .{ .template = false, .readonly = true });
    pub const RENDERER = bridge.property(WebGLRenderingContext.RENDERER, .{ .template = false, .readonly = true });
    pub const VERSION = bridge.property(WebGLRenderingContext.VERSION, .{ .template = false, .readonly = true });
    pub const MAX_CUBE_MAP_TEXTURE_SIZE = bridge.property(WebGLRenderingContext.MAX_CUBE_MAP_TEXTURE_SIZE, .{ .template = false, .readonly = true });
    pub const MAX_RENDERBUFFER_SIZE = bridge.property(WebGLRenderingContext.MAX_RENDERBUFFER_SIZE, .{ .template = false, .readonly = true });

    pub const ARRAY_BUFFER = bridge.property(WebGLRenderingContext.ARRAY_BUFFER, .{ .template = false, .readonly = true });
    pub const ELEMENT_ARRAY_BUFFER = bridge.property(WebGLRenderingContext.ELEMENT_ARRAY_BUFFER, .{ .template = false, .readonly = true });
    pub const STATIC_DRAW = bridge.property(WebGLRenderingContext.STATIC_DRAW, .{ .template = false, .readonly = true });
    pub const FLOAT = bridge.property(WebGLRenderingContext.FLOAT, .{ .template = false, .readonly = true });
    pub const TRIANGLES = bridge.property(WebGLRenderingContext.TRIANGLES, .{ .template = false, .readonly = true });
    pub const POINTS = bridge.property(WebGLRenderingContext.POINTS, .{ .template = false, .readonly = true });
    pub const LINES = bridge.property(WebGLRenderingContext.LINES, .{ .template = false, .readonly = true });
    pub const COLOR_BUFFER_BIT = bridge.property(WebGLRenderingContext.COLOR_BUFFER_BIT, .{ .template = false, .readonly = true });
    pub const DEPTH_BUFFER_BIT = bridge.property(WebGLRenderingContext.DEPTH_BUFFER_BIT, .{ .template = false, .readonly = true });
    pub const STENCIL_BUFFER_BIT = bridge.property(WebGLRenderingContext.STENCIL_BUFFER_BIT, .{ .template = false, .readonly = true });
    pub const VERTEX_SHADER = bridge.property(WebGLRenderingContext.VERTEX_SHADER, .{ .template = false, .readonly = true });
    pub const FRAGMENT_SHADER = bridge.property(WebGLRenderingContext.FRAGMENT_SHADER, .{ .template = false, .readonly = true });
    pub const COMPILE_STATUS = bridge.property(WebGLRenderingContext.COMPILE_STATUS, .{ .template = false, .readonly = true });
    pub const LINK_STATUS = bridge.property(WebGLRenderingContext.LINK_STATUS, .{ .template = false, .readonly = true });
    pub const HIGH_FLOAT = bridge.property(WebGLRenderingContext.HIGH_FLOAT, .{ .template = false, .readonly = true });
    pub const MEDIUM_FLOAT = bridge.property(WebGLRenderingContext.MEDIUM_FLOAT, .{ .template = false, .readonly = true });
    pub const LOW_FLOAT = bridge.property(WebGLRenderingContext.LOW_FLOAT, .{ .template = false, .readonly = true });
    pub const HIGH_INT = bridge.property(WebGLRenderingContext.HIGH_INT, .{ .template = false, .readonly = true });
    pub const MEDIUM_INT = bridge.property(WebGLRenderingContext.MEDIUM_INT, .{ .template = false, .readonly = true });
    pub const LOW_INT = bridge.property(WebGLRenderingContext.LOW_INT, .{ .template = false, .readonly = true });
    pub const RGBA = bridge.property(WebGLRenderingContext.RGBA, .{ .template = false, .readonly = true });
    pub const UNSIGNED_BYTE = bridge.property(WebGLRenderingContext.UNSIGNED_BYTE, .{ .template = false, .readonly = true });

    // Generated by compatibility/bindings/fill.mjs from the pinned WebIDL.
    pub const ACTIVE_ATTRIBUTES = bridge.property(0x8B89, .{ .template = true });
    pub const ACTIVE_TEXTURE = bridge.property(0x84E0, .{ .template = true });
    pub const ACTIVE_UNIFORMS = bridge.property(0x8B86, .{ .template = true });
    pub const ALPHA_BITS = bridge.property(0x0D55, .{ .template = true });
    pub const ALPHA = bridge.property(0x1906, .{ .template = true });
    pub const ALWAYS = bridge.property(0x0207, .{ .template = true });
    pub const ARRAY_BUFFER_BINDING = bridge.property(0x8894, .{ .template = true });
    pub const ATTACHED_SHADERS = bridge.property(0x8B85, .{ .template = true });
    pub const BACK = bridge.property(0x0405, .{ .template = true });
    pub const BLEND_COLOR = bridge.property(0x8005, .{ .template = true });
    pub const BLEND_DST_ALPHA = bridge.property(0x80CA, .{ .template = true });
    pub const BLEND_DST_RGB = bridge.property(0x80C8, .{ .template = true });
    pub const BLEND_EQUATION_ALPHA = bridge.property(0x883D, .{ .template = true });
    pub const BLEND_EQUATION_RGB = bridge.property(0x8009, .{ .template = true });
    pub const BLEND_EQUATION = bridge.property(0x8009, .{ .template = true });
    pub const BLEND_SRC_ALPHA = bridge.property(0x80CB, .{ .template = true });
    pub const BLEND_SRC_RGB = bridge.property(0x80C9, .{ .template = true });
    pub const BLEND = bridge.property(0x0BE2, .{ .template = true });
    pub const BLUE_BITS = bridge.property(0x0D54, .{ .template = true });
    pub const BOOL_VEC2 = bridge.property(0x8B57, .{ .template = true });
    pub const BOOL_VEC3 = bridge.property(0x8B58, .{ .template = true });
    pub const BOOL_VEC4 = bridge.property(0x8B59, .{ .template = true });
    pub const BOOL = bridge.property(0x8B56, .{ .template = true });
    pub const BROWSER_DEFAULT_WEBGL = bridge.property(0x9244, .{ .template = true });
    pub const BUFFER_SIZE = bridge.property(0x8764, .{ .template = true });
    pub const BUFFER_USAGE = bridge.property(0x8765, .{ .template = true });
    pub const BYTE = bridge.property(0x1400, .{ .template = true });
    pub const CCW = bridge.property(0x0901, .{ .template = true });
    pub const CLAMP_TO_EDGE = bridge.property(0x812F, .{ .template = true });
    pub const COLOR_ATTACHMENT0 = bridge.property(0x8CE0, .{ .template = true });
    pub const COLOR_CLEAR_VALUE = bridge.property(0x0C22, .{ .template = true });
    pub const COLOR_WRITEMASK = bridge.property(0x0C23, .{ .template = true });
    pub const COMPRESSED_TEXTURE_FORMATS = bridge.property(0x86A3, .{ .template = true });
    pub const CONSTANT_ALPHA = bridge.property(0x8003, .{ .template = true });
    pub const CONSTANT_COLOR = bridge.property(0x8001, .{ .template = true });
    pub const CONTEXT_LOST_WEBGL = bridge.property(0x9242, .{ .template = true });
    pub const CULL_FACE_MODE = bridge.property(0x0B45, .{ .template = true });
    pub const CULL_FACE = bridge.property(0x0B44, .{ .template = true });
    pub const CURRENT_PROGRAM = bridge.property(0x8B8D, .{ .template = true });
    pub const CURRENT_VERTEX_ATTRIB = bridge.property(0x8626, .{ .template = true });
    pub const CW = bridge.property(0x0900, .{ .template = true });
    pub const DECR_WRAP = bridge.property(0x8508, .{ .template = true });
    pub const DECR = bridge.property(0x1E03, .{ .template = true });
    pub const DELETE_STATUS = bridge.property(0x8B80, .{ .template = true });
    pub const DEPTH_ATTACHMENT = bridge.property(0x8D00, .{ .template = true });
    pub const DEPTH_BITS = bridge.property(0x0D56, .{ .template = true });
    pub const DEPTH_CLEAR_VALUE = bridge.property(0x0B73, .{ .template = true });
    pub const DEPTH_COMPONENT = bridge.property(0x1902, .{ .template = true });
    pub const DEPTH_COMPONENT16 = bridge.property(0x81A5, .{ .template = true });
    pub const DEPTH_FUNC = bridge.property(0x0B74, .{ .template = true });
    pub const DEPTH_RANGE = bridge.property(0x0B70, .{ .template = true });
    pub const DEPTH_STENCIL_ATTACHMENT = bridge.property(0x821A, .{ .template = true });
    pub const DEPTH_STENCIL = bridge.property(0x84F9, .{ .template = true });
    pub const DEPTH_TEST = bridge.property(0x0B71, .{ .template = true });
    pub const DEPTH_WRITEMASK = bridge.property(0x0B72, .{ .template = true });
    pub const DITHER = bridge.property(0x0BD0, .{ .template = true });
    pub const DONT_CARE = bridge.property(0x1100, .{ .template = true });
    pub const DST_ALPHA = bridge.property(0x0304, .{ .template = true });
    pub const DST_COLOR = bridge.property(0x0306, .{ .template = true });
    pub const DYNAMIC_DRAW = bridge.property(0x88E8, .{ .template = true });
    pub const ELEMENT_ARRAY_BUFFER_BINDING = bridge.property(0x8895, .{ .template = true });
    pub const EQUAL = bridge.property(0x0202, .{ .template = true });
    pub const FASTEST = bridge.property(0x1101, .{ .template = true });
    pub const FLOAT_MAT2 = bridge.property(0x8B5A, .{ .template = true });
    pub const FLOAT_MAT3 = bridge.property(0x8B5B, .{ .template = true });
    pub const FLOAT_MAT4 = bridge.property(0x8B5C, .{ .template = true });
    pub const FLOAT_VEC2 = bridge.property(0x8B50, .{ .template = true });
    pub const FLOAT_VEC3 = bridge.property(0x8B51, .{ .template = true });
    pub const FLOAT_VEC4 = bridge.property(0x8B52, .{ .template = true });
    pub const FRAMEBUFFER_ATTACHMENT_OBJECT_NAME = bridge.property(0x8CD1, .{ .template = true });
    pub const FRAMEBUFFER_ATTACHMENT_OBJECT_TYPE = bridge.property(0x8CD0, .{ .template = true });
    pub const FRAMEBUFFER_ATTACHMENT_TEXTURE_CUBE_MAP_FACE = bridge.property(0x8CD3, .{ .template = true });
    pub const FRAMEBUFFER_ATTACHMENT_TEXTURE_LEVEL = bridge.property(0x8CD2, .{ .template = true });
    pub const FRAMEBUFFER_BINDING = bridge.property(0x8CA6, .{ .template = true });
    pub const FRAMEBUFFER_COMPLETE = bridge.property(0x8CD5, .{ .template = true });
    pub const FRAMEBUFFER_INCOMPLETE_ATTACHMENT = bridge.property(0x8CD6, .{ .template = true });
    pub const FRAMEBUFFER_INCOMPLETE_DIMENSIONS = bridge.property(0x8CD9, .{ .template = true });
    pub const FRAMEBUFFER_INCOMPLETE_MISSING_ATTACHMENT = bridge.property(0x8CD7, .{ .template = true });
    pub const FRAMEBUFFER_UNSUPPORTED = bridge.property(0x8CDD, .{ .template = true });
    pub const FRAMEBUFFER = bridge.property(0x8D40, .{ .template = true });
    pub const FRONT_AND_BACK = bridge.property(0x0408, .{ .template = true });
    pub const FRONT_FACE = bridge.property(0x0B46, .{ .template = true });
    pub const FRONT = bridge.property(0x0404, .{ .template = true });
    pub const FUNC_ADD = bridge.property(0x8006, .{ .template = true });
    pub const FUNC_REVERSE_SUBTRACT = bridge.property(0x800B, .{ .template = true });
    pub const FUNC_SUBTRACT = bridge.property(0x800A, .{ .template = true });
    pub const GENERATE_MIPMAP_HINT = bridge.property(0x8192, .{ .template = true });
    pub const GEQUAL = bridge.property(0x0206, .{ .template = true });
    pub const GREATER = bridge.property(0x0204, .{ .template = true });
    pub const GREEN_BITS = bridge.property(0x0D53, .{ .template = true });
    pub const IMPLEMENTATION_COLOR_READ_FORMAT = bridge.property(0x8B9B, .{ .template = true });
    pub const IMPLEMENTATION_COLOR_READ_TYPE = bridge.property(0x8B9A, .{ .template = true });
    pub const INCR_WRAP = bridge.property(0x8507, .{ .template = true });
    pub const INCR = bridge.property(0x1E02, .{ .template = true });
    pub const INT_VEC2 = bridge.property(0x8B53, .{ .template = true });
    pub const INT_VEC3 = bridge.property(0x8B54, .{ .template = true });
    pub const INT_VEC4 = bridge.property(0x8B55, .{ .template = true });
    pub const INT = bridge.property(0x1404, .{ .template = true });
    pub const INVALID_ENUM = bridge.property(0x0500, .{ .template = true });
    pub const INVALID_FRAMEBUFFER_OPERATION = bridge.property(0x0506, .{ .template = true });
    pub const INVALID_OPERATION = bridge.property(0x0502, .{ .template = true });
    pub const INVALID_VALUE = bridge.property(0x0501, .{ .template = true });
    pub const INVERT = bridge.property(0x150A, .{ .template = true });
    pub const KEEP = bridge.property(0x1E00, .{ .template = true });
    pub const LEQUAL = bridge.property(0x0203, .{ .template = true });
    pub const LESS = bridge.property(0x0201, .{ .template = true });
    pub const LINE_LOOP = bridge.property(0x0002, .{ .template = true });
    pub const LINE_STRIP = bridge.property(0x0003, .{ .template = true });
    pub const LINE_WIDTH = bridge.property(0x0B21, .{ .template = true });
    pub const LINEAR_MIPMAP_LINEAR = bridge.property(0x2703, .{ .template = true });
    pub const LINEAR_MIPMAP_NEAREST = bridge.property(0x2701, .{ .template = true });
    pub const LINEAR = bridge.property(0x2601, .{ .template = true });
    pub const LUMINANCE_ALPHA = bridge.property(0x190A, .{ .template = true });
    pub const LUMINANCE = bridge.property(0x1909, .{ .template = true });
    pub const MIRRORED_REPEAT = bridge.property(0x8370, .{ .template = true });
    pub const NEAREST_MIPMAP_LINEAR = bridge.property(0x2702, .{ .template = true });
    pub const NEAREST_MIPMAP_NEAREST = bridge.property(0x2700, .{ .template = true });
    pub const NEAREST = bridge.property(0x2600, .{ .template = true });
    pub const NEVER = bridge.property(0x0200, .{ .template = true });
    pub const NICEST = bridge.property(0x1102, .{ .template = true });
    pub const NO_ERROR = bridge.property(0, .{ .template = true });
    pub const NONE = bridge.property(0, .{ .template = true });
    pub const NOTEQUAL = bridge.property(0x0205, .{ .template = true });
    pub const ONE_MINUS_CONSTANT_ALPHA = bridge.property(0x8004, .{ .template = true });
    pub const ONE_MINUS_CONSTANT_COLOR = bridge.property(0x8002, .{ .template = true });
    pub const ONE_MINUS_DST_ALPHA = bridge.property(0x0305, .{ .template = true });
    pub const ONE_MINUS_DST_COLOR = bridge.property(0x0307, .{ .template = true });
    pub const ONE_MINUS_SRC_ALPHA = bridge.property(0x0303, .{ .template = true });
    pub const ONE_MINUS_SRC_COLOR = bridge.property(0x0301, .{ .template = true });
    pub const ONE = bridge.property(1, .{ .template = true });
    pub const OUT_OF_MEMORY = bridge.property(0x0505, .{ .template = true });
    pub const PACK_ALIGNMENT = bridge.property(0x0D05, .{ .template = true });
    pub const POLYGON_OFFSET_FACTOR = bridge.property(0x8038, .{ .template = true });
    pub const POLYGON_OFFSET_FILL = bridge.property(0x8037, .{ .template = true });
    pub const POLYGON_OFFSET_UNITS = bridge.property(0x2A00, .{ .template = true });
    pub const RED_BITS = bridge.property(0x0D52, .{ .template = true });
    pub const RENDERBUFFER_ALPHA_SIZE = bridge.property(0x8D53, .{ .template = true });
    pub const RENDERBUFFER_BINDING = bridge.property(0x8CA7, .{ .template = true });
    pub const RENDERBUFFER_BLUE_SIZE = bridge.property(0x8D52, .{ .template = true });
    pub const RENDERBUFFER_DEPTH_SIZE = bridge.property(0x8D54, .{ .template = true });
    pub const RENDERBUFFER_GREEN_SIZE = bridge.property(0x8D51, .{ .template = true });
    pub const RENDERBUFFER_HEIGHT = bridge.property(0x8D43, .{ .template = true });
    pub const RENDERBUFFER_INTERNAL_FORMAT = bridge.property(0x8D44, .{ .template = true });
    pub const RENDERBUFFER_RED_SIZE = bridge.property(0x8D50, .{ .template = true });
    pub const RENDERBUFFER_STENCIL_SIZE = bridge.property(0x8D55, .{ .template = true });
    pub const RENDERBUFFER_WIDTH = bridge.property(0x8D42, .{ .template = true });
    pub const RENDERBUFFER = bridge.property(0x8D41, .{ .template = true });
    pub const REPEAT = bridge.property(0x2901, .{ .template = true });
    pub const REPLACE = bridge.property(0x1E01, .{ .template = true });
    pub const RGB = bridge.property(0x1907, .{ .template = true });
    pub const RGB5_A1 = bridge.property(0x8057, .{ .template = true });
    pub const RGB565 = bridge.property(0x8D62, .{ .template = true });
    pub const RGBA4 = bridge.property(0x8056, .{ .template = true });
    pub const RGBA8 = bridge.property(0x8058, .{ .template = true });
    pub const SAMPLE_ALPHA_TO_COVERAGE = bridge.property(0x809E, .{ .template = true });
    pub const SAMPLE_BUFFERS = bridge.property(0x80A8, .{ .template = true });
    pub const SAMPLE_COVERAGE_INVERT = bridge.property(0x80AB, .{ .template = true });
    pub const SAMPLE_COVERAGE_VALUE = bridge.property(0x80AA, .{ .template = true });
    pub const SAMPLE_COVERAGE = bridge.property(0x80A0, .{ .template = true });
    pub const SAMPLER_2D = bridge.property(0x8B5E, .{ .template = true });
    pub const SAMPLER_CUBE = bridge.property(0x8B60, .{ .template = true });
    pub const SAMPLES = bridge.property(0x80A9, .{ .template = true });
    pub const SCISSOR_BOX = bridge.property(0x0C10, .{ .template = true });
    pub const SCISSOR_TEST = bridge.property(0x0C11, .{ .template = true });
    pub const SHADER_TYPE = bridge.property(0x8B4F, .{ .template = true });
    pub const SHORT = bridge.property(0x1402, .{ .template = true });
    pub const SRC_ALPHA_SATURATE = bridge.property(0x0308, .{ .template = true });
    pub const SRC_ALPHA = bridge.property(0x0302, .{ .template = true });
    pub const SRC_COLOR = bridge.property(0x0300, .{ .template = true });
    pub const STENCIL_ATTACHMENT = bridge.property(0x8D20, .{ .template = true });
    pub const STENCIL_BACK_FAIL = bridge.property(0x8801, .{ .template = true });
    pub const STENCIL_BACK_FUNC = bridge.property(0x8800, .{ .template = true });
    pub const STENCIL_BACK_PASS_DEPTH_FAIL = bridge.property(0x8802, .{ .template = true });
    pub const STENCIL_BACK_PASS_DEPTH_PASS = bridge.property(0x8803, .{ .template = true });
    pub const STENCIL_BACK_REF = bridge.property(0x8CA3, .{ .template = true });
    pub const STENCIL_BITS = bridge.property(0x0D57, .{ .template = true });
    pub const STENCIL_CLEAR_VALUE = bridge.property(0x0B91, .{ .template = true });
    pub const STENCIL_FAIL = bridge.property(0x0B94, .{ .template = true });
    pub const STENCIL_FUNC = bridge.property(0x0B92, .{ .template = true });
    pub const STENCIL_INDEX8 = bridge.property(0x8D48, .{ .template = true });
    pub const STENCIL_PASS_DEPTH_FAIL = bridge.property(0x0B95, .{ .template = true });
    pub const STENCIL_PASS_DEPTH_PASS = bridge.property(0x0B96, .{ .template = true });
    pub const STENCIL_REF = bridge.property(0x0B97, .{ .template = true });
    pub const STENCIL_TEST = bridge.property(0x0B90, .{ .template = true });
    pub const STREAM_DRAW = bridge.property(0x88E0, .{ .template = true });
    pub const TEXTURE_2D = bridge.property(0x0DE1, .{ .template = true });
    pub const TEXTURE_BINDING_2D = bridge.property(0x8069, .{ .template = true });
    pub const TEXTURE_BINDING_CUBE_MAP = bridge.property(0x8514, .{ .template = true });
    pub const TEXTURE_CUBE_MAP_NEGATIVE_X = bridge.property(0x8516, .{ .template = true });
    pub const TEXTURE_CUBE_MAP_NEGATIVE_Y = bridge.property(0x8518, .{ .template = true });
    pub const TEXTURE_CUBE_MAP_NEGATIVE_Z = bridge.property(0x851A, .{ .template = true });
    pub const TEXTURE_CUBE_MAP_POSITIVE_X = bridge.property(0x8515, .{ .template = true });
    pub const TEXTURE_CUBE_MAP_POSITIVE_Y = bridge.property(0x8517, .{ .template = true });
    pub const TEXTURE_CUBE_MAP_POSITIVE_Z = bridge.property(0x8519, .{ .template = true });
    pub const TEXTURE_CUBE_MAP = bridge.property(0x8513, .{ .template = true });
    pub const TEXTURE_MAG_FILTER = bridge.property(0x2800, .{ .template = true });
    pub const TEXTURE_MIN_FILTER = bridge.property(0x2801, .{ .template = true });
    pub const TEXTURE_WRAP_S = bridge.property(0x2802, .{ .template = true });
    pub const TEXTURE_WRAP_T = bridge.property(0x2803, .{ .template = true });
    pub const TEXTURE = bridge.property(0x1702, .{ .template = true });
    pub const TEXTURE0 = bridge.property(0x84C0, .{ .template = true });
    pub const TEXTURE1 = bridge.property(0x84C1, .{ .template = true });
    pub const TEXTURE10 = bridge.property(0x84CA, .{ .template = true });
    pub const TEXTURE11 = bridge.property(0x84CB, .{ .template = true });
    pub const TEXTURE12 = bridge.property(0x84CC, .{ .template = true });
    pub const TEXTURE13 = bridge.property(0x84CD, .{ .template = true });
    pub const TEXTURE14 = bridge.property(0x84CE, .{ .template = true });
    pub const TEXTURE15 = bridge.property(0x84CF, .{ .template = true });
    pub const TEXTURE16 = bridge.property(0x84D0, .{ .template = true });
    pub const TEXTURE17 = bridge.property(0x84D1, .{ .template = true });
    pub const TEXTURE18 = bridge.property(0x84D2, .{ .template = true });
    pub const TEXTURE19 = bridge.property(0x84D3, .{ .template = true });
    pub const TEXTURE2 = bridge.property(0x84C2, .{ .template = true });
    pub const TEXTURE20 = bridge.property(0x84D4, .{ .template = true });
    pub const TEXTURE21 = bridge.property(0x84D5, .{ .template = true });
    pub const TEXTURE22 = bridge.property(0x84D6, .{ .template = true });
    pub const TEXTURE23 = bridge.property(0x84D7, .{ .template = true });
    pub const TEXTURE24 = bridge.property(0x84D8, .{ .template = true });
    pub const TEXTURE25 = bridge.property(0x84D9, .{ .template = true });
    pub const TEXTURE26 = bridge.property(0x84DA, .{ .template = true });
    pub const TEXTURE27 = bridge.property(0x84DB, .{ .template = true });
    pub const TEXTURE28 = bridge.property(0x84DC, .{ .template = true });
    pub const TEXTURE29 = bridge.property(0x84DD, .{ .template = true });
    pub const TEXTURE3 = bridge.property(0x84C3, .{ .template = true });
    pub const TEXTURE30 = bridge.property(0x84DE, .{ .template = true });
    pub const TEXTURE31 = bridge.property(0x84DF, .{ .template = true });
    pub const TEXTURE4 = bridge.property(0x84C4, .{ .template = true });
    pub const TEXTURE5 = bridge.property(0x84C5, .{ .template = true });
    pub const TEXTURE6 = bridge.property(0x84C6, .{ .template = true });
    pub const TEXTURE7 = bridge.property(0x84C7, .{ .template = true });
    pub const TEXTURE8 = bridge.property(0x84C8, .{ .template = true });
    pub const TEXTURE9 = bridge.property(0x84C9, .{ .template = true });
    pub const TRIANGLE_FAN = bridge.property(0x0006, .{ .template = true });
    pub const TRIANGLE_STRIP = bridge.property(0x0005, .{ .template = true });
    pub const UNPACK_ALIGNMENT = bridge.property(0x0CF5, .{ .template = true });
    pub const UNPACK_COLORSPACE_CONVERSION_WEBGL = bridge.property(0x9243, .{ .template = true });
    pub const UNPACK_FLIP_Y_WEBGL = bridge.property(0x9240, .{ .template = true });
    pub const UNPACK_PREMULTIPLY_ALPHA_WEBGL = bridge.property(0x9241, .{ .template = true });
    pub const UNSIGNED_INT = bridge.property(0x1405, .{ .template = true });
    pub const UNSIGNED_SHORT_4_4_4_4 = bridge.property(0x8033, .{ .template = true });
    pub const UNSIGNED_SHORT_5_5_5_1 = bridge.property(0x8034, .{ .template = true });
    pub const UNSIGNED_SHORT_5_6_5 = bridge.property(0x8363, .{ .template = true });
    pub const UNSIGNED_SHORT = bridge.property(0x1403, .{ .template = true });
    pub const VALIDATE_STATUS = bridge.property(0x8B83, .{ .template = true });
    pub const VERTEX_ATTRIB_ARRAY_BUFFER_BINDING = bridge.property(0x889F, .{ .template = true });
    pub const VERTEX_ATTRIB_ARRAY_ENABLED = bridge.property(0x8622, .{ .template = true });
    pub const VERTEX_ATTRIB_ARRAY_NORMALIZED = bridge.property(0x886A, .{ .template = true });
    pub const VERTEX_ATTRIB_ARRAY_POINTER = bridge.property(0x8645, .{ .template = true });
    pub const VERTEX_ATTRIB_ARRAY_SIZE = bridge.property(0x8623, .{ .template = true });
    pub const VERTEX_ATTRIB_ARRAY_STRIDE = bridge.property(0x8624, .{ .template = true });
    pub const VERTEX_ATTRIB_ARRAY_TYPE = bridge.property(0x8625, .{ .template = true });
    pub const VIEWPORT = bridge.property(0x0BA2, .{ .template = true });
    pub const ZERO = bridge.property(0, .{ .template = true });
};

pub const ContextAttributes = struct {
    alpha: bool = true,
    antialias: bool = true,
    depth: bool = true,
    desynchronized: bool = false,
    failIfMajorPerformanceCaveat: bool = false,
    powerPreference: []const u8 = "default",
    premultipliedAlpha: bool = true,
    preserveDrawingBuffer: bool = false,
    stencil: bool = false,
    xrCompatible: bool = false,
};

pub const WebGLBuffer = opaqueResource("WebGLBuffer");
pub const WebGLShader = opaqueResource("WebGLShader");
pub const WebGLProgram = opaqueResource("WebGLProgram");
pub const WebGLTexture = opaqueResource("WebGLTexture");
pub const WebGLFramebuffer = opaqueResource("WebGLFramebuffer");
pub const WebGLRenderbuffer = opaqueResource("WebGLRenderbuffer");
pub const WebGLUniformLocation = opaqueResource("WebGLUniformLocation");

fn opaqueResource(comptime type_name: []const u8) type {
    return struct {
        const Self = @This();

        _: u8 = 0,

        pub const JsApi = struct {
            pub const bridge = js.Bridge(Self);

            pub const Meta = struct {
                pub const name = type_name;
                pub const prototype_chain = bridge.prototypeChain();
                pub var class_id: bridge.ClassId = undefined;
            };
        };
    };
}

// getContext('web-gl') currently returns null, so this cannot be tested
// const testing = @import("../../../../testing/testing.zig");
// test "WebApi: WebGLRenderingContext" {
//     try testing.htmlRunner("canvas/webgl_rendering_context.html", .{});
// }
