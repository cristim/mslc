// The same inside a helper, whose reference is a pointer: 21.
// EXPECT: valid
// DISASM-MATCH: OpIAdd %uint %[0-9]+ %[A-Za-z0-9_]+[^=%]+OpStore %[0-9]+ %[0-9]+[^=%]+%[0-9]+ = OpLoad %_arr_[A-Za-z0-9_]+ %[0-9]+[^=%]+%[0-9]+ = OpFunctionCall
#include <metal_stdlib>
using namespace metal;
uint g(const thread array<uint, 2> &a, uint b) { return a[0] * 10u + b; }
uint h(const thread array<uint, 2> &a, thread array<uint, 2> &b) { return g(a, b[0]++); }
kernel void k(device uint *o [[buffer(0)]]) {
    array<uint, 2> a = { { 1u, 2u } };
    o[0] = h(a, a);
}
