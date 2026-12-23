// EXPECT: error rgba8unorm<float4>
//
// Apple refuses a copy between two ALU types.
#include <metal_stdlib>
using namespace metal;
kernel void pixel_types_other_t(device rgba8unorm<half4> *p [[buffer(0)]], device rgba8snorm<half4> *s [[buffer(1)]],
    device float4 *o [[buffer(2)]], uint i [[thread_position_in_grid]]) {
    device rgba8unorm<float4> *q = (device rgba8unorm<float4> *)s; p[0] = q[0];
}
