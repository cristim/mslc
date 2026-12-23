// EXPECT: error also matches the standard library's "unpack_snorm10a2_to_float"
// The helper has the library's parameters, so the call is ambiguous.
#include <metal_stdlib>
using namespace metal;
float4 unpack_snorm10a2_to_float(uint a) { return float4(1.0); }
kernel void k(device float4* o [[buffer(0)]]) { o[0] = unpack_snorm10a2_to_float(7u); }
