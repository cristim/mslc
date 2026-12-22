// EXPECT: error brace initialization of rgba8unorm<half4> is not lowered
//
// A braced list would fill the stored bits.
#include <metal_stdlib>
using namespace metal;
kernel void pixel_types_brace(device rgba8unorm<half4> *p [[buffer(0)]], device half4 *o [[buffer(1)]]) {
    rgba8unorm<half4> x = {o[0]}; p[0] = x;
}
