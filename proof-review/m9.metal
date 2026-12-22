// EXPECT valid: zero, NaN-free anisotropic and min-clamped gradients; Log2 must not see 0
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<float> a [[texture(0)]], depth2d<float> z [[texture(1)]], sampler s [[sampler(0)]], constant int2& q [[buffer(0)]], device float4* o [[buffer(1)]]) {
  o[0] = a.sample(s, float2(0.25), gradient2d(float2(0), float2(0)), q);
  o[1] = a.sample(s, float2(0.25), gradient2d(float2(0.5, 0), float2(0, 0.01)), min_lod_clamp(1), q);
  o[2] = z.sample_compare(s, float2(0.25), 0.5, gradient2d(float2(0.1), float2(0)), q);
}
