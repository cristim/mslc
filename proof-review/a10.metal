// EXPECT: valid; full table of 128, and is_null of the last element; size() is 128
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], array<texture2d<float>, 128> t, uint g [[thread_position_in_grid]]) {
    o[0] = is_null_texture(t[g % t.size()]) ? 0 : t[127].read(uint2(0)).x; o[1] = is_null_texture(t[127]) ? 1 : 0;
}
