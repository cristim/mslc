// EXPECT: valid
// DISASM-MATCH: OpExtInst %float %[0-9]+ Fma
// x *= y computes the product and assigns it: the fused multiply-adds are there with nothing else calling for them.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_float8x8 x, y;
	simdgroup_load(x, a);
	simdgroup_load(y, a + 64);
	x *= y;
	simdgroup_store(x, o);
}
