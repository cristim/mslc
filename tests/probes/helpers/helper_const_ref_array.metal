// One array passed twice: 9.
// EXPECT: valid
// DISASM-NO-MATCH: OpFunctionParameter %_arr_
// DISASM-CAPTURE: (%[0-9]+) = OpVariable %_ptr_Function__arr_[A-Za-z0-9_]+ Function
// DISASM-MATCH-CAPTURED: OpFunctionCall %uint %[0-9]+ $1 $1
#include <metal_stdlib>
using namespace metal;
uint ar(const thread array<uint, 3> &a, thread array<uint, 3> &b) {
    uint s = 0u;
    for (uint i = 0u; i < 3u; ++i) { b[i] += 1u; s += a[i]; }
    return s;
}
kernel void k(device uint *o [[buffer(0)]]) {
    array<uint, 3> a = { { 1u, 2u, 3u } };
    o[0] = ar(a, a);
}
