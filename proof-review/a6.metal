// EXPECT valid: non-uniform array element: the loaded image and the OpSampledImage are both decorated NonUniform, and OpImageQuerySizeLod, OpImageQueryLevels and OpImageQueryLod read those ids
#include <metal_stdlib>
using namespace metal;
struct R { array<texture2d_array<float>, 4> t [[id(0)]]; array<texture3d<float>, 4> v [[id(4)]]; };
fragment float4 f(float4 p [[position]], constant R& r [[buffer(1)]], sampler s [[sampler(0)]], constant int3& q [[buffer(0)]]) {
  uint i = uint(p.x) & 3u;
  return r.t[i].sample(s, p.xy / 64.0f, 1u, bias(0.5f), int2(q.x, q.y)) + r.v[i].sample(s, p.xyz / 64.0f, q);
}
