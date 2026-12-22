#include <metal_stdlib>
using namespace metal;
struct M { texture2d<float> t; sampler s; };
fragment float4 f(float4 p [[position]], M m) { M n = m; return n.t.sample(n.s, p.xy); }
kernel void k(device float* o [[buffer(0)]]) { o[0] = 1; }
