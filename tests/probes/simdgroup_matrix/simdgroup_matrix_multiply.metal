// EXPECT: valid
// DISASM-MATCH: OpExtInst %float %[0-9]+ Fma
// DISASM-NOT: OpGroupNonUniform
// DISASM-NOT: OpCapability Float16
// DISASM-NOT: OpFMul
// simdgroup_multiply, simdgroup_multiply_accumulate (the destination may be an operand), operator* and operator*=:
// every term is added by a fused multiply-add, as on Apple, so no OpFMul and no subgroup operation appears.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_float8x8 x, y, d;
	simdgroup_load(x, a);
	simdgroup_load(y, a + 64);
	simdgroup_multiply(d, x, y);
	simdgroup_multiply_accumulate(d, x, y, d);
	simdgroup_multiply(x, x, x);
	simdgroup_store(d, o);
	simdgroup_store(x * y * d, o + 64);
	y *= x;
	simdgroup_store(y, o + 128);
}
