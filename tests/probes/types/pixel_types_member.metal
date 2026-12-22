// EXPECT: error rgba8unorm<half4>
//
// A pixel data type has no components to name.
#include <metal_stdlib>
using namespace metal;
kernel void pixel_types_member(device rgba8unorm<half4> *p [[buffer(0)]], device half4 *o [[buffer(1)]]) {
    o[0].x = p[0].x;
}
