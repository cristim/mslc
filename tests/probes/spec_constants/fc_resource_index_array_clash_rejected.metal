// EXPECT: error the texture index c + 3 is used by more than one parameter
// An array of four at c takes c to c + 3.
#include <metal_stdlib>
using namespace metal;
constant int c [[function_constant(0)]];
constant int d = c + 3;
kernel void k(array<texture2d<float>, 4> a [[texture(c)]], texture2d<float> b [[texture(d)]],
              device float4 *o [[buffer(0)]]) { o[0] = a[0].read(uint2(0)) + b.read(uint2(0)); }
