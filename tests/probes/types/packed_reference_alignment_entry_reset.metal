// EXPECT: valid
// DISASM-MATCH: OpLoad %v3float %[0-9A-Za-z_]+ Aligned 4
// DISASM-MATCH: OpLoad %v3float %[0-9A-Za-z_]+ Aligned 16
// DISASM-MATCH: OpStore %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ Aligned 4
// DISASM-MATCH: OpStore %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ Aligned 16
// DISASM-MATCH: OpLoad %v4half %[0-9A-Za-z_]+ Aligned 2
// DISASM-MATCH: OpStore %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ Aligned 8
//
// MSL 4.1 section 2.2.3: block member 0 is packed in the first kernel, unpacked
// in the second and packed again in the third; no packed mark carries from one
// entry point to the next (#523).
#include <metal_stdlib>
using namespace metal;
kernel void y3a(constant packed_float3& p [[buffer(0)]], device float3& q [[buffer(1)]]) { q = p; }
kernel void y3b(constant float3& p [[buffer(0)]], device packed_float3& q [[buffer(1)]]) { q = p; }
kernel void y3c(constant packed_half4& p [[buffer(0)]], device half4& q [[buffer(1)]]) { q = p; }
