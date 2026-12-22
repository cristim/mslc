// EXPECT: error rgba8snorm<half4>
//
// No conversion between two pixel data types.
#include <metal_stdlib>
using namespace metal;
half4 half_of(half4 v) { return v; }
kernel void pixel_types_other_pixel(device rgba8unorm<half4> *p [[buffer(0)]], device rgba8snorm<half4> *s [[buffer(1)]],
    device float4 *o [[buffer(2)]]) {
    p[0] = s[0];
}
