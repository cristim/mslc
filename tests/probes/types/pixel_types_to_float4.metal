// EXPECT: error rgba8unorm<half4> converts to its ALU type
//
// Apple refuses it: float4 is not the ALU type.
#include <metal_stdlib>
using namespace metal;
kernel void pixel_types_to_float4(device rgba8unorm<half4> *p [[buffer(0)]], device rgba8snorm<half4> *s [[buffer(1)]],
    device float4 *o [[buffer(2)]], uint i [[thread_position_in_grid]]) {
    float4 v = p[0]; o[0] = v;
}
