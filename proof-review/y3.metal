// EXPECT valid : member 0 is packed in y3a and unpacked in y3b (Aligned 16 there), packed again in y3c; no mark carries over
#include <metal_stdlib>
using namespace metal;
kernel void y3a(constant packed_float3& p [[buffer(0)]], device float3& q [[buffer(1)]]) { q = p; }
kernel void y3b(constant float3& p [[buffer(0)]], device packed_float3& q [[buffer(1)]]) { q = p; }
kernel void y3c(constant packed_half4& p [[buffer(0)]], device half4& q [[buffer(1)]]) { q = p; }
