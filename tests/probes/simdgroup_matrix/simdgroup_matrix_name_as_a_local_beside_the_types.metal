// EXPECT: valid
// DISASM-MATCH: OpTypeArray %float %uint_64
// The same names as locals in a file that also uses the matrix types through their aliases.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_float8x8 m;
	simdgroup_load(m, a);
	float simdgroup_matrix = a[1];
	if (simdgroup_matrix < 3.0f) { simdgroup_store(m, o); }
}
