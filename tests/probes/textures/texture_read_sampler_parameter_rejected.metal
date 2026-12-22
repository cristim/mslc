// EXPECT: error read with a sampler is lowered with a constexpr sampler
// A sampler argument's address mode is the host's, which the shader cannot see.
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<float> t [[texture(0)]], sampler s [[sampler(0)]], device float4* o [[buffer(0)]])
{ o[0] = t.read(s, int2(-1)); }
