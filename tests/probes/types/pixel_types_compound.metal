// EXPECT: error this use of metal::rgba8unorm<half4> is not lowered
//
// Apple refuses compound assignment to a pixel data type.
#include <metal_stdlib>
using namespace metal;
kernel void pixel_types_compound(device rgba8unorm<half4> *p [[buffer(0)]], device rgba8snorm<half4> *s [[buffer(1)]],
    device float4 *o [[buffer(2)]], uint i [[thread_position_in_grid]]) {
    p[0] += half4(0.5h);
}
