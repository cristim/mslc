// EXPECT: valid
// MSL 2.12.1: a helper takes the array by value, with size() and a run time index, and passes it on to another.
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpTypePointer UniformConstant %_arr_[0-9A-Za-z_]+
// DISASM-MATCH-CAPTURED: OpFunctionParameter $1
// DISASM: OpCapability SampledImageArrayNonUniformIndexing
#include <metal_stdlib>
using namespace metal;
float one(array<texture2d<float>, 4> t, uint i) { return t[i].read(uint2(0)).x; }
float sum(const array<texture2d<float>, 4> t) {
    float s = 0;
    for (uint i = 0; i < t.size(); i++) s += one(t, i);
    return s;
}
kernel void k(device float* o [[buffer(0)]], array<texture2d<float>, 4> t [[texture(0)]]) {
    o[0] = sum(t);
}
