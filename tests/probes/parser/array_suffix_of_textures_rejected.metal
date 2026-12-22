// EXPECT: error is an array of textures or samplers
// It used to be read as one texture.
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<float> t[] [[texture(0)]], device float4 *o [[buffer(1)]]) { o[0] = t.read(uint2(0)); }
