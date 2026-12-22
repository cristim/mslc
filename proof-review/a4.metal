// EXPECT valid: scalar coordinates are broadcast, a negative int layer converts through uint, integer textures, vertex stage reads level 0 or Lod bias
#include <metal_stdlib>
using namespace metal;
struct V { float4 p [[position]]; };
vertex V vs(uint i [[vertex_id]], texture2d_array<int> a [[texture(0)]], texture3d<uint> v [[texture(1)]], sampler s [[sampler(0)]], constant int& l [[buffer(0)]]) {
  V o; int2 q = int2(int(i), -1);
  o.p = float4(a.sample(s, 0.5f, l, q)) + float4(v.sample(s, 0.5f, bias(1), min_lod_clamp(2), int3(q, 1)));
  return o;
}
