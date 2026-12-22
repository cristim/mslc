// EXPECT: error reading the value of rg11b10f<half3> is not lowered yet
//
// Not converted yet.
#include <metal_stdlib>
using namespace metal;
half4 half_of(half4 v) { return v; }
kernel void pixel_types_packed_float_load(device rgba8unorm<half4> *p [[buffer(0)]], device rgba8snorm<half4> *s [[buffer(1)]],
    device float4 *o [[buffer(2)]]) {
    rg11b10f<half3> x = ((device rg11b10f<half3>*)p)[0]; half3 v = x; o[0].xyz = float3(v);
}
