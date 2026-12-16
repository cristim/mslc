// EXPECT: valid
// DISASM-MATCH: OpExtInst %half %[0-9]+ Fma
// DISASM-NOT: OpExtInst %float
// With every matrix half the sum is kept in half: no float fused multiply-add is emitted.
#include <metal_stdlib>
using namespace metal;
kernel void k(device half* h [[buffer(0)]], device half* o [[buffer(1)]]) {
	simdgroup_half8x8 x, y, d;
	simdgroup_load(x, h);
	simdgroup_load(y, h + 64);
	simdgroup_multiply_accumulate(d, x, y, x);
	simdgroup_store(d * x, o);
}
