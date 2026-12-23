// EXPECT: error takes the sampler indices 14 to 17, and the last index is 15
#include <metal_stdlib>
using namespace metal;
kernel void k(array<sampler, 4> s [[sampler(14)]], texture2d<float> t, device float* o [[buffer(0)]]) {
    o[0] = t.sample(s[0], float2(0)).x;
}
