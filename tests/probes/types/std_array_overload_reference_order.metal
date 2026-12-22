// EXPECT: valid
// MSL 2.12.1, C++17 [dcl.init.ref]: a const reference names the array, so f reads what the other argument has written.
// DISASM-CAPTURE: OpIAdd %uint %[0-9A-Za-z_]+ %[0-9A-Za-z_]+[^=]+(%[0-9A-Za-z_]+) = OpLoad %_arr_uint_uint_2
// DISASM-MATCH-CAPTURED: = OpFunctionCall %uint %[0-9A-Za-z_]+ $1 %[0-9A-Za-z_]+
#include <metal_stdlib>
using namespace metal;
static uint f(const thread array<uint, 2> &a, uint b) { return a[0] * 10 + b; }
static uint f(array<uint, 3> a, uint b) { return 99; }
kernel void k(device uint *o [[buffer(0)]]) {
  array<uint, 2> a = { { 1, 2 } };
  o[0] = f(a, a[0]++);
}
