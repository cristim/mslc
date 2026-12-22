// Constant indices that differ, and two arrays: 2 and 7.
// EXPECT: valid
// DISASM-MATCH: (%[0-9]+) = OpLoad %[A-Za-z0-9_]+ %[0-9]+[^=%]+%[0-9]+ = OpFunctionCall %uint %[0-9]+ %[0-9]+ %[0-9]+[^ 0-9]
#include <metal_stdlib>
using namespace metal;
uint pick(const thread array<uint, 3> &a, thread array<uint, 3> &b) { b[0] += 1u; return a[1]; }
uint ar(const thread array<uint, 3> &a, thread array<uint, 3> &b) {
    uint s = 0u;
    for (uint i = 0u; i < 3u; ++i) { b[i] += 1u; s += a[i]; }
    return s;
}
kernel void k(device uint *o [[buffer(0)]]) {
    array<uint, 3> a = { { 1u, 2u, 3u } };
    array<uint, 3> b = { { 1u, 2u, 3u } };
    o[0] = pick(a, a);
    o[1] = ar(a, b);
}
