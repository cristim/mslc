// EXPECT: error this use of rgba8unorm<half4> is not lowered
//
// The specification compares a pixel data type with its ALU type only.
#include <metal_stdlib>
using namespace metal;
half4 half_of(half4 v) { return v; }
kernel void pixel_types_compare(device rgba8unorm<half4> *p [[buffer(0)]], device rgba8snorm<half4> *s [[buffer(1)]],
    device float4 *o [[buffer(2)]]) {
    o[0] = all(p[0] == p[1]) ? o[1] : o[2];
}
