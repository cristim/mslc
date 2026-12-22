// EXPECT: error is handed to "fill", which calls is_null_texture on it or writes it as float or half
// The whole array would pass the index of its first element, which it does not have.
#include <metal_stdlib>
using namespace metal;
constant int c [[function_constant(0)]];
void fill(array<texture2d<float, access::write>, 2> t, uint i) { t[i].write(float4(1), uint2(0)); }
kernel void k(array<texture2d<float, access::write>, 2> t [[texture(c)]], uint g [[thread_position_in_grid]]) {
  fill(t, g % 2);
}
