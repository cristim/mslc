// EXPECT: valid
// No texture, sampler or [[id]]: an ordinary buffer with no ArgumentBuffer entry.
// REFLECT-NOT: ArgumentBuffer
#include <metal_stdlib>
using namespace metal;
struct R { float4 k; device float* p; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]]) { o[0] = r.k + r.p[0]; }
