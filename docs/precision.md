<!-- Copyright (C) 2026 Lubos Dolezel -->

# Precision differences

Where the SPIR-V mslc makes is only close to what Metal specifies. "Metal" means
the Metal Shading Language specification (MSL; section 8 gives the error
bounds).

| Operation | What Metal promises | What mslc gives | Where in the source |
| --- | --- | --- | --- |
| Fast math | With fast math on, the handling of NaN and infinity is undefined and the sign of a zero may be ignored (MSL 1.6.3 and 8.1). | Always safe math: float arithmetic is `NoContraction` and `SignedZeroInfNanPreserve` is requested. GLSL.std.450 instructions and matrix-times-vector or -matrix products are not decorated. | `src/spirv.cpp` (`Builder::serialize`), `src/sema/module.cpp` (`Emitter::emitEntryPoint`) |
| `half` arithmetic | `half` is IEEE binary16. | 16-bit SPIR-V floats. Some functions are computed in float and narrowed. | `src/sema/helpers_emit_math.cpp` |
| Trigonometric, exponential and logarithm functions | An error bound per function (MSL section 8). | GLSL.std.450 instructions, some with special values fixed up, at the accuracy of the Vulkan driver, which may be looser. | `src/sema/helpers_emit_math.cpp` (`Emitter::emitComposedMath`) |
| `pow`, `powr` | x to the power y; `powr` is for x >= 0. With fast math both may be `exp2(y * log2(x))` (MSL 8.4). | GLSL.std.450 `Pow` of the magnitude, with the signs and special values selected around it; the accuracy is the driver's. | `src/sema/helpers_emit_math.cpp` (`Emitter::emitComposedMath`) |
| Float to integer | Rounds toward zero; a NaN gives 0 (MSL 8.6). | A NaN is replaced by 0, then `OpConvertFToS`/`OpConvertFToU`. A value out of range gives whatever the driver gives. | `src/sema/convert.cpp` (`Emitter::convert`) |
| Float to half | Rounds ties to even; numbers that are denormal as a half are kept (MSL 2.23 and 8.6). | `OpQuantizeToF16`, so that a driver cannot drop the narrowing, then `OpFConvert`; the rounding direction is the driver's. | `src/sema/convert.cpp` (`Emitter::roundedForHalf`) |
| Sampler LOD bias | `bias(b)` adds to the level of detail. | The SPIR-V `Bias` operand in fragment functions; in vertex and kernel functions `bias(b)` becomes the explicit level b. A `constexpr` sampler's own bias is added to it in fragment functions; elsewhere, and with `level` or gradients, it is refused. | `src/sema/textures_sample_read.cpp` |
| Line and point coverage | `[[point_size]]` gives a point's size. | The `PointSize` built-in; coverage is the Vulkan rasterizer's. | `src/sema/stage_in_out.cpp` |
| Tessellation factor rounding | The partition mode says how factors are rounded. | `[[patch]]` functions are refused, so nothing is rounded. | `src/parser/declarations.cpp` |
