// EXPECT: valid
// MSL 6.16: an auto helper first called with a pointer that starts inside an array. Its function
// type holds the int offset operand.
// DISASM-MATCH: OpTypeFunction %float %_ptr_Function__arr_float_uint_4 %int
// DISASM-CAPTURE: (%[A-Za-z0-9_]+) = OpIAdd %int %int_0 %int_1
// DISASM-MATCH-CAPTURED: OpFunctionCall %float %[A-Za-z0-9_]+ %[A-Za-z0-9_]+ $1
#include <metal_stdlib>
using namespace metal;
auto first(thread float* p) { return p[0]; }
kernel void k(device float* o [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	float a[4] = { 1, 2, 3, 4 };
	o[0] = first(a + 1);
}
