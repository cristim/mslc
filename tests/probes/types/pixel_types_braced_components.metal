// EXPECT: error brace initialization of metal::rgba8unorm<half4> takes one value
//
// Apple refuses a list of components.
#include <metal_stdlib>
using namespace metal;
kernel void pixel_types_braced_components(device rgba8unorm<half4> *p [[buffer(0)]], device rgba8snorm<half4> *s [[buffer(1)]],
    device float4 *o [[buffer(2)]], uint i [[thread_position_in_grid]]) {
    rgba8unorm<half4> x = {1.0h, 0.5h, 0.25h, 0.0h}; p[0] = x;
}
