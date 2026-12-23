// EXPECT: valid
// A parameter, a local and a const local with a run-time value shadow a file constant: none is that constant.
// DISASM-MATCH: OpImageQuerySizeLod
// DISASM-NOT: ConstOffset
#include <metal_stdlib>
using namespace metal;
constant int2 off = int2(1, 0);
static float4 h(texture2d<float> a, sampler s, int2 off) { return a.sample(s, float2(0.25), level(1), off); }
kernel void k(texture2d<float> a [[texture(0)]], sampler s [[sampler(0)]], constant int2& q [[buffer(0)]], device float4* o [[buffer(1)]]) {
  o[0] = h(a, s, q);
  { int2 off = q; o[1] = a.sample(s, float2(0.25), level(1), off); }
  { const int2 off = q; o[2] = a.sample(s, float2(0.25), level(1), off); }
}
