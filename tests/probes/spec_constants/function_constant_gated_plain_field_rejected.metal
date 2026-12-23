// EXPECT: error is lowered on a [[color(n)]], [[sample_mask]] or vertex [[attribute(n)]] field only
// MSL 5.8.1.6. A gated field with no such attribute is not lowered.
#include <metal_stdlib>
using namespace metal;
constant bool g [[function_constant(0)]];
struct S { float4 q [[function_constant(g)]]; };
kernel void k(device float *o [[buffer(0)]]) { o[0] = 1; }
