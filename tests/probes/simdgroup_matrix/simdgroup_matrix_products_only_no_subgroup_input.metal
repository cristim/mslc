// EXPECT: valid
// DISASM-NOT: SubgroupSize
// DISASM-NOT: GroupNonUniform
// DISASM-MATCH: Fma
// A file that names neither simdgroup_load nor simdgroup_store gets neither, so its kernel reads no subgroup size
// and needs no subgroup capability.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], uint i [[thread_position_in_grid]]) {
	simdgroup_float8x8 m(a[i]);
	simdgroup_float8x8 n = m * m;
	a[i] = 1.0f;
}
