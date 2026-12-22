// A later argument writes the array, so the copy is loaded after it: 21.
// EXPECT: valid
// DISASM-MATCH: OpIAdd %uint %[0-9]+ %[A-Za-z0-9_]+[^=%]+OpStore %[0-9]+ %[0-9]+[^=%]+%[0-9]+ = OpLoad %_arr_[A-Za-z0-9_]+ %[0-9]+[^=%]+%[0-9]+ = OpFunctionCall
#include <metal_stdlib>
using namespace metal;
uint f(const thread array<uint, 2> &a, uint b) { return a[0] * 10u + b; }
kernel void k(device uint *o [[buffer(0)]]) {
    array<uint, 2> a = { { 1u, 2u } };
    o[0] = f(a, a[0]++);
}
