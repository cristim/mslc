// EXPECT: valid; an alias of a dynamic element keeps its flag bit (index 5 + i), and a member function takes the array
#include <metal_stdlib>
using namespace metal;
struct S { float g(array<texture2d<float>, 2> r, uint i) { return r[i].read(uint2(0)).x; } };
kernel void k(device float* o [[buffer(0)]], array<texture2d<float, access::write>, 2> t [[texture(5)]], array<texture2d<float>, 2> r, uint g [[thread_position_in_grid]]) {
    texture2d<float, access::write> x = t[g & 1]; if (!is_null_texture(x)) x.write(float4(1), uint2(0)); S s; o[0] = s.g(r, g & 1);
}
