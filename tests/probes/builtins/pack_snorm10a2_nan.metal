// EXPECT: valid
// A NaN is replaced by 0 before the scaling; the clamp alone would make it -511.
// DISASM-CAPTURE: (%[0-9]+) = OpIsNan %bool (%[0-9]+)
// DISASM-CAPTURE: (%[0-9]+) = OpSelect %float %[0-9]+ %float_0[_0-9]* %
// DISASM-MATCH-CAPTURED: OpSelect %float $1 %float_0[_0-9]* $2[^0-9]
// DISASM-MATCH-CAPTURED: OpFMul %float $3 %float_511
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]], device const float4* f [[buffer(1)]]) { o[0] = pack_float_to_snorm10a2(f[0]); }
