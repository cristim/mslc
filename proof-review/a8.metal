// EXPECT valid: a helper with array and 3D textures at level(l) and with gradient3d; layers and sizes as in a2 and a3, one OpImageQueryLevels per computed level
#include <metal_stdlib>
using namespace metal;
static float4 h(texture2d_array<float> a, texture3d<float> v, sampler s, float l, int2 q) {
  return a.sample(s, float2(0.25f), 2u, level(l), q) + v.sample(s, float3(0.25f), gradient3d(float3(l), float3(0.1f)), int3(q, q.x));
}
fragment float4 f(float4 p [[position]], texture2d_array<float> t [[texture(0)]], texture3d<float> v [[texture(8)]], sampler s [[sampler(0)]], constant int2& q [[buffer(0)]]) {
  return h(t, v, s, p.y, q) + t.sample(s, p.xy / 64.0f, 1u, q);
}
