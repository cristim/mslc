// EXPECT: valid
// b cannot be rewritten, so it keeps its struct, and then a, which passes it one, cannot be either; neither is used.
#include <metal_stdlib>
using namespace metal;
struct S { texture2d<float> t; sampler x; };

float4 b(S s);
float4 a(S s) { return b(s); }
float4 b(S s) { S copy = s; return copy.t.sample(copy.x, float2(0), level(0)); }

kernel void k(device float* o [[buffer(0)]]) { o[0] = 1; }
