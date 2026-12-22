// EXPECT valid: gradient path on arrays: both OpImageQuerySizeLod are v3uint, each shuffled to v2uint, OpFMul v2float, Grad v2float
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d_array<float> a [[texture(0)]], depth2d_array<float> d [[texture(1)]], sampler s [[sampler(0)]], constant int2& q [[buffer(0)]], constant float2& x [[buffer(1)]], device float4* o [[buffer(2)]]) {
  o[0] = a.sample(s, x, 3u, gradient2d(x, x.yx), min_lod_clamp(1.0f), q);
  o[1] = d.sample_compare(s, x, 3u, 0.5f, gradient2d(x, x.yx), q);
}
