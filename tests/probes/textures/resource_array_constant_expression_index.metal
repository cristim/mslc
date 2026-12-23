// EXPECT: valid
// A constant index that is not a literal is a constant index: no dynamic indexing capability.
// DISASM-NOT: ArrayDynamicIndexing
// DISASM-NOT: NonUniform
#include <metal_stdlib>
using namespace metal;
constant uint first = 1;
kernel void k(device float* o [[buffer(0)]], array<texture2d<float>, 4> t) {
    constexpr uint i = 2;
    o[0] = t[i].read(uint2(0)).x + t[first + 1].read(uint2(0)).x + t[t.size() - 1].read(uint2(0)).x;
}
