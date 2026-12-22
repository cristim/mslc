// EXPECT: valid
// A negative field takes the negated quotient.
// DISASM-CAPTURE: (%[0-9]+) = OpFNegate %float (%[0-9]+)
// DISASM-MATCH: OpSLessThan %bool %[0-9]+ %int_0
// DISASM-MATCH-CAPTURED: OpSelect %float %[0-9]+ $1 $2[^0-9]
#include <metal_stdlib>
using namespace metal;
kernel void k(device float4* o [[buffer(0)]], device const uint* w [[buffer(1)]]) { o[0] = unpack_snorm10a2_to_float(w[0]); }
