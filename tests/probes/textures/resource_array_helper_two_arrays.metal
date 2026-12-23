// EXPECT: valid
// One helper, emitted once, called with two arrays.
// DISASM-MATCH: OpFunctionCall %.*OpFunctionCall %
// DISASM-NO-MATCH: OpFunctionParameter %.*OpFunctionParameter %
#include <metal_stdlib>
using namespace metal;
float f(array<texture2d<float>, 2> t) { return t[1].read(uint2(0)).x; }
kernel void k(device float* o [[buffer(0)]], array<texture2d<float>, 2> a, array<texture2d<float>, 2> b) {
    o[0] = f(a) + f(b);
}
