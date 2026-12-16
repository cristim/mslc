// EXPECT: valid
// DISASM-CAPTURE: OpFunctionCall %void %[0-9]+ %[0-9]+ %[0-9]+ %[0-9]+ (%[0-9]+)[^ %0-9]
// DISASM-MATCH-CAPTURED: $1 = OpConstantNull
// simdgroup_multiply accumulates onto the zero matrix, not onto what its destination held.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_float8x8 x, y, d;
	simdgroup_load(x, a);
	simdgroup_load(y, a + 64);
	simdgroup_multiply(d, x, y);
	simdgroup_store(d, o);
}
