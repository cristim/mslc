// EXPECT: valid
// A field is multiplied by the rounded 1 / 511, not divided, and held at -1 or above, as Apple's GPU does.
// DISASM-MATCH: OpFMul %float %[0-9]+ %float_0_00195694[0-9]*
// DISASM-MATCH: OpExtInst %float %[0-9]+ NMax %[0-9]+ %float_n1
// DISASM-NOT: OpFNegate
// DISASM-NOT: FindUMsb
#include <metal_stdlib>
using namespace metal;
kernel void k(device float4* o [[buffer(0)]], device const uint* w [[buffer(1)]]) { o[0] = unpack_snorm10a2_to_float(w[0]); }
