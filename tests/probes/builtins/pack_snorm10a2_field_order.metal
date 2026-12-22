// EXPECT: valid
// The first component is in the lowest bits: components 0 to 2 are scaled by 511 and clamped to [-511, 511],
// component 3 by 1, and it is placed at bit 30.
// DISASM-MATCH: OpExtInst %float %[0-9]+ NClamp %[0-9]+ %float_n511(_[0-9]+)? %float_511
// DISASM-MATCH: OpCompositeExtract %float %[0-9]+ 0.*OpFMul %float %[0-9]+ %float_511.*OpBitwiseAnd %uint %[0-9]+ %uint_1023.*OpCompositeExtract %float %[0-9]+ 1
// DISASM-MATCH: OpCompositeExtract %float %[0-9]+ 3.*OpFMul %float %[0-9]+ %float_1(_[0-9]+)?[^0-9].*OpBitwiseAnd %uint %[0-9]+ %uint_3(_[0-9]+)?[^0-9].*OpShiftLeftLogical %uint %[0-9]+ %uint_30
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]], device const float4* f [[buffer(1)]]) { o[0] = pack_float_to_snorm10a2(f[0]); }
