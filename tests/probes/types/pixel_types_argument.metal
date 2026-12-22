// EXPECT: error this use of rgba8unorm<half4> is not lowered
//
// Passing one for its ALU type is not an assignment.
#include <metal_stdlib>
using namespace metal;
half4 half_of(half4 v) { return v; }
kernel void pixel_types_argument(device rgba8unorm<half4> *p [[buffer(0)]], device rgba8snorm<half4> *s [[buffer(1)]],
    device float4 *o [[buffer(2)]]) {
    o[0] = float4(half_of(p[0]));
}
