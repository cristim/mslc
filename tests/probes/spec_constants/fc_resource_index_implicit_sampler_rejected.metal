// EXPECT: error another parameter's sampler index is a function constant
// MSL 5.8.1.4. The lowest free index would depend on the constant.
#include <metal_stdlib>
using namespace metal;
constant int c [[function_constant(0)]];
kernel void k(sampler x [[sampler(c)]], sampler y, texture2d<float> t, device float4 *o [[buffer(0)]]) {
    o[0] = t.sample(x, float2(0), level(0)) + t.sample(y, float2(0), level(0));
}
