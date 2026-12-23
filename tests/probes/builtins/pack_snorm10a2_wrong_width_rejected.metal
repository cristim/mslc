// EXPECT: error pack_float_to_snorm10a2 takes a float4
// Metal declares no three-component snorm10a2 pack.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]], device const float3* f [[buffer(1)]]) { o[0] = pack_float_to_snorm10a2(f[0]); }
