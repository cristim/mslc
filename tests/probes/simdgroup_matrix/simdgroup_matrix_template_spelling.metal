// EXPECT: valid
// DISASM-MATCH: OpTypeArray %float %uint_64
// DISASM-MATCH: OpTypeArray %half %uint_64
// simdgroup_matrix<T, 8, 8> and simdgroup_matrix<T, 8> name the same types as the aliases, qualified or not.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device half* h [[buffer(1)]]) {
	simdgroup_matrix<float, 8, 8> m;
	metal::simdgroup_matrix<half, 8> n;
	simdgroup_float8x8 same = m;
	simdgroup_load(same, a);
	simdgroup_load(n, h);
	m = same;
	simdgroup_store(m, a + 64);
	simdgroup_store(n, h + 64);
}
