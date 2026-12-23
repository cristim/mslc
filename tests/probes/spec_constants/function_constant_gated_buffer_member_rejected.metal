// EXPECT: error which is not lowered in a buffer
// MSL 5.8.1.6. A buffer struct would change its layout.
#include <metal_stdlib>
using namespace metal;
constant bool g [[function_constant(0)]];
struct S { float4 q [[attribute(0), function_constant(g)]]; };
kernel void k(device S *s [[buffer(0)]]) { s[0].q = float4(1); }
