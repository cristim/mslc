// EXPECT: valid; t[2] reads null word 1 bit 1 (index 33) and srgb word 5 mask 2; t[0] is word 0 bit 31
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], array<texture2d<float, access::write>, 3> t [[texture(31)]]) {
    if (!is_null_texture(t[2])) t[2].write(float4(0.5), uint2(0));
    o[0] = is_null_texture(t[0]) ? 1 : 0;
}
