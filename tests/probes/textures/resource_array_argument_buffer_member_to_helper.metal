// EXPECT: valid
// An argument buffer's array of textures is passed whole to a helper.
// DISASM: OpFunctionCall
#include <metal_stdlib>
using namespace metal;
struct R { array<texture2d<float>, 4> t [[id(0)]]; };
float f(array<texture2d<float>, 4> t, uint i) { return t[i].read(uint2(0)).x; }
kernel void k(constant R& r [[buffer(0)]], device float* o [[buffer(1)]], uint g [[thread_position_in_grid]]) {
    o[0] = f(r.t, g);
}
