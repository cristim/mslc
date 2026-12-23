// EXPECT: valid
// A helper nothing calls is left as written, whatever its body does with the struct.
#include <metal_stdlib>
using namespace metal;
struct S { texture2d<float> a; sampler x; };
float4 look(S s, float2 u) { S t = s; return t.a.sample(t.x, u, level(0)); }
kernel void k(device float* o [[buffer(0)]]) { o[0] = 1; }
