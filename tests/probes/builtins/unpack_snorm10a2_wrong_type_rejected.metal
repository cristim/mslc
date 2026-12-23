// EXPECT: error unpack_snorm10a2_to_float takes a uint
// A vector is not the packed word.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float4* o [[buffer(0)]], device const uint2* w [[buffer(1)]]) { o[0] = unpack_snorm10a2_to_float(w[0]); }
