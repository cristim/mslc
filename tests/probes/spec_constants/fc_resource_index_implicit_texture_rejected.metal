// EXPECT: error another parameter's texture index is a function constant
// MSL 5.8.1.4. The lowest free index would depend on the constant.
#include <metal_stdlib>
using namespace metal;
constant int c [[function_constant(0)]];
kernel void k(texture2d<float> x [[texture(c)]], texture2d<float> y, device float4 *o [[buffer(0)]]) {
    o[0] = x.read(uint2(0)) + y.read(uint2(0));
}
