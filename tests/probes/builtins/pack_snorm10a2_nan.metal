// EXPECT: valid
// A NaN packs as -max, -511 or -1 in the 2-bit field, as measured on the Apple GPU: each lane goes unchanged to
// NClamp, which turns a NaN into its lower bound. No test replaces it with 0.
// DISASM-MATCH: OpExtInst %float %[0-9]+ NClamp %[0-9]+ %float_n511(_[0-9]+)? %float_511
// DISASM-MATCH: OpExtInst %float %[0-9]+ NClamp %[0-9]+ %float_n1(_[0-9]+)? %float_1
// DISASM-NOT: OpIsNan
// DISASM-NOT: OpSelect
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]], device const float4* f [[buffer(1)]]) { o[0] = pack_float_to_snorm10a2(f[0]); }
