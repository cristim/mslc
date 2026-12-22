// The later argument writes another element, or only reads: 12, 13 and 12.
// EXPECT: valid
// DISASM-CAPTURE: (%[0-9]+) = OpLoad %_arr_uint_uint_2 %[0-9]+[^ 0-9]
// DISASM-MATCH-CAPTURED: OpFunctionCall %uint %[0-9]+ $1 %[0-9]+[^ 0-9]
#include <metal_stdlib>
using namespace metal;
uint f(const thread array<uint, 2> &a, uint b) { return a[0] * 10u + b; }
kernel void k(device uint *o [[buffer(0)]]) {
    array<uint, 2> a = { { 1u, 2u } };
    o[0] = f(a, a[1]++);
    o[1] = f(a, a[1]);
    o[2] = f(a, a[0] + 1u);
}
