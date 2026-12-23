// EXPECT: error is not a buffer, a texture or a sampler
// FLAG: --stage
// FLAG: fragment
// The selected entry point is still refused.
using namespace metal;
struct R { texture2d<float> t; int c; };
fragment float4 f(R r) { return r.t.read(uint2(0)); }
kernel void k(device float* o [[buffer(0)]]) { o[0] = 1; }
