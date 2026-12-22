// EXPECT: valid
// The index of an element is evaluated once, for a method call and for a helper's argument.
// DISASM-MATCH: OpFunctionCall %uint %.*OpFunctionCall %uint %
// DISASM-NO-MATCH: OpFunctionCall %uint %.*OpFunctionCall %uint %.*OpFunctionCall %uint %
// DISASM-MATCH: OpFunctionCall %float %
#include <metal_stdlib>
using namespace metal;
uint next(thread uint& j) { return j++; }
float rd(texture2d<float> x) { return x.read(uint2(0)).x; }
kernel void k(device float* o [[buffer(0)]], array<texture2d<float>, 4> t) {
    uint j = 0;
    o[0] = t[next(j)].read(uint2(0)).x;
    o[1] = rd(t[next(j)]);
}
