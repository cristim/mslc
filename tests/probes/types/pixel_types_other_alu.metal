// EXPECT: error rgba8unorm<half4> is assigned from a value of its ALU type
//
// half4 is the ALU type, not float4.
#include <metal_stdlib>
using namespace metal;
half4 half_of(half4 v) { return v; }
kernel void pixel_types_other_alu(device rgba8unorm<half4> *p [[buffer(0)]], device rgba8snorm<half4> *s [[buffer(1)]],
    device float4 *o [[buffer(2)]]) {
    p[0] = o[0];
}
