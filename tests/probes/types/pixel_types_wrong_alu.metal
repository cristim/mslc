// EXPECT: error rgba8unorm<T> takes half4 or float4 as T
//
// MSL 2.7, table 2.6.
#include <metal_stdlib>
using namespace metal;
kernel void pixel_types_wrong_alu(device rgba8unorm<half4> *p [[buffer(0)]], device half4 *o [[buffer(1)]]) {
    rgba8unorm<uint4> x = p[0]; p[1] = x;
}
