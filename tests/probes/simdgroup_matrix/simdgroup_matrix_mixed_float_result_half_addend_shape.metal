// EXPECT: valid
// DISASM-MATCH: OpExtInst %float %[0-9]+ Fma
// DISASM-NOT: OpExtInst %half
// A float result with a half matrix added is summed in float too: one half operand does not narrow the sum.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device half* h [[buffer(1)]]) {
	simdgroup_float8x8 x, y, d;
	simdgroup_half8x8 c;
	simdgroup_load(x, a);
	simdgroup_load(y, a + 64);
	simdgroup_load(c, h);
	simdgroup_multiply_accumulate(d, x, y, c);
	simdgroup_store(d, a + 128);
}
