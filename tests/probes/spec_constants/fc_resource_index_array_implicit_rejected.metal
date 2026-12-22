// EXPECT: error has no [[texture(n)]], and another parameter's texture index is a function constant
// Which indices the array leaves free depends on the constant.
#include <metal_stdlib>
using namespace metal;
constant int c [[function_constant(0)]];
kernel void k(array<texture2d<float>, 4> a [[texture(c)]], texture2d<float> b, device float4 *o [[buffer(0)]]) {
  o[0] = a[0].read(uint2(0)) + b.read(uint2(0));
}
