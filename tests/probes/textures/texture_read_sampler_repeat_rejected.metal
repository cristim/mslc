// EXPECT: error whose address modes are all clamp_to_edge
// MSL 4.1 6.13 lines 11391 to 11395 define these reads with clamp-to-edge; what another address mode does is not said.
#include <metal_stdlib>
using namespace metal;
constexpr sampler s(address::repeat);
kernel void k(texture2d<float> t [[texture(0)]], device float4* o [[buffer(0)]]) { o[0] = t.read(s, int2(-1)); }
