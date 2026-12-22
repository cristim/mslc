// EXPECT: valid; buffer, texture and sampler spaces separate: t 0-2, u 3, s 1-2, r 0, 128 textures would not fit
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o, array<texture2d<float>, 3> t, texture2d<float> u, array<sampler, 2> s [[sampler(1)]], sampler r) {
    o[0] = t[2].sample(s[1], float2(0)).x + u.sample(r, float2(0)).x;
}
