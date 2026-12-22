// EXPECT: valid
// A const on a by-value parameter is not part of the signature, so this declares one function.
// DISASM-NO-MATCH: OpFunction %.*OpFunction %.*OpFunction %
#include <metal_stdlib>
using namespace metal;
float f(array<texture2d<float>, 2> t);
float f(const array<texture2d<float>, 2> t) { return t[1].read(uint2(0)).x; }
kernel void k(device float* o [[buffer(0)]], array<texture2d<float>, 2> a) {
    o[0] = f(a);
}
