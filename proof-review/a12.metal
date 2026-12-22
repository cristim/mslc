// EXPECT: loud error or an encoded write; a helper's write to an element of an sRGB texture must not be silently unencoded
#include <metal_stdlib>
using namespace metal;
void w(array<texture2d<float, access::write>, 2> t, uint i) { t[i].write(float4(0.5), uint2(0)); }
kernel void k(array<texture2d<float, access::write>, 2> t [[texture(0)]], uint g [[thread_position_in_grid]]) { w(t, g & 1); }
