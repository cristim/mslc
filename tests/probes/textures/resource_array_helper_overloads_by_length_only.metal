// EXPECT: valid
// Two functions that differ in the array's length only, each with its own default argument.
// DISASM-MATCH: OpTypeArray %[0-9A-Za-z_]+ %uint_2
// DISASM-MATCH: OpTypeArray %[0-9A-Za-z_]+ %uint_3
#include <metal_stdlib>
using namespace metal;
float f(array<texture2d<float>, 2> t, uint x = 0) { return t[1].read(uint2(x)).x; }
float f(array<texture2d<float>, 3> t, uint x = 1) { return t[2].read(uint2(x)).x; }
kernel void k(device float* o [[buffer(0)]], array<texture2d<float>, 2> a, array<texture2d<float>, 3> b) {
    o[0] = f(a) + f(b);
}
