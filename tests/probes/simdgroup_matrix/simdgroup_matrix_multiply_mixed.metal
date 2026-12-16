// EXPECT: valid
// DISASM-MATCH: OpExtInst %float %[0-9]+ Fma
// DISASM-NOT: OpExtInst %half
// A half result of float and half operands is summed in float and converted at the end, as Apple does: no half
// fused multiply-add is emitted. The product a * b has the type of a.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device half* h [[buffer(1)]]) {
	simdgroup_float8x8 x, d;
	simdgroup_half8x8 y, e;
	simdgroup_load(x, a);
	simdgroup_load(y, h);
	simdgroup_multiply(e, x, y);
	simdgroup_multiply_accumulate(d, y, y, x);
	simdgroup_multiply_accumulate(e, y, y, x);
	simdgroup_half8x8 f = y * x;
	x *= y;
	simdgroup_store(d, a + 64);
	simdgroup_store(e, h + 64);
	simdgroup_store(f, h + 128);
	simdgroup_store(x, a + 128);
}
