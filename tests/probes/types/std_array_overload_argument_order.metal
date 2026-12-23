// EXPECT: valid
// MSL 2.12.1, C++17 [expr.shift]: the left operand of << is evaluated first, so the array is copied before change()
// writes it.
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpLoad %_arr_uint_uint_2 %[0-9A-Za-z_]+[^=]+= OpFunctionCall %_struct_
// DISASM-MATCH-CAPTURED: = OpFunctionCall %uint %[0-9A-Za-z_]+ $1 %[0-9A-Za-z_]+
#include <metal_stdlib>
using namespace metal;
struct M { uint t; };
static M change(thread array<uint, 2> &a) { a[1] = 50; M m; m.t = 4; return m; }
static uint operator<<(array<uint, 2> a, M m) { return m.t + a[1]; }
static uint operator<<(array<uint, 3> a, M m) { return 9; }
kernel void k(device uint *o [[buffer(0)]]) {
  array<uint, 2> a = { { 1, 2 } };
  o[0] = a << change(a);
}
