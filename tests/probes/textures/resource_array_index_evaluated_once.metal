// EXPECT: valid
// The index of an element is evaluated once, for a method call and for a helper's argument.
// DISASM-MATCH: OpFunctionCall %
// DISASM-NO-MATCH: OpFunctionCall %.*OpFunctionCall %
#include <metal_stdlib>
using namespace metal;
uint next(thread uint& j) { return j++; }
kernel void k(device float* o [[buffer(0)]], array<texture2d<float>, 4> t) {
    uint j = 0;
    o[0] = t[next(j)].read(uint2(0)).x;
}
