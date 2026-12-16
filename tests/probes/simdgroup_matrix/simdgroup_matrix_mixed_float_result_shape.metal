// EXPECT: valid
// DISASM-MATCH: OpExtInst %float %[0-9]+ Fma
// DISASM-NOT: OpExtInst %half
// A float result of half operands is summed in float, as Apple does: no half fused multiply-add is emitted.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device half* h [[buffer(1)]]) {
	simdgroup_float8x8 c, d;
	simdgroup_half8x8 x, y;
	simdgroup_load(c, a);
	simdgroup_load(x, h);
	simdgroup_load(y, h + 64);
	simdgroup_multiply_accumulate(d, x, y, c);
	simdgroup_store(d, a + 64);
}
