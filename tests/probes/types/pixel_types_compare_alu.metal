// EXPECT: error write a value of its ALU type before it
//
// Apple finds pixel == half4 ambiguous.
#include <metal_stdlib>
using namespace metal;
kernel void pixel_types_compare_alu(device rgba8unorm<half4> *p [[buffer(0)]], device rgba8snorm<half4> *s [[buffer(1)]],
    device float4 *o [[buffer(2)]], uint i [[thread_position_in_grid]]) {
    o[0] = float4(p[0] == half4(o[1]));
}
