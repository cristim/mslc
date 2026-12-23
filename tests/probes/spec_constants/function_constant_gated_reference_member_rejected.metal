// EXPECT: error which is not lowered in a buffer
// MSL 5.8.1.6, issue #528: a struct with a gated field taken by reference has a buffer layout too.
#include <metal_stdlib>
using namespace metal;
constant bool g [[function_constant(0)]];
struct S { float4 p [[attribute(0)]]; float4 q [[attribute(1), function_constant(g)]]; };
kernel void k(constant S &s [[buffer(0)]], device float4 *o [[buffer(1)]]) { o[0] = s.p; }
