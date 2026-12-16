// EXPECT: valid
// DISASM-MATCH: OpTypeArray %_struct_[0-9]+ %uint_4
// An array of matrices, and a matrix as a struct field, are loaded and stored in place.
#include <metal_stdlib>
using namespace metal;
struct Pair { simdgroup_float8x8 m; int tag; };
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_float8x8 m[4];
	Pair p;
	simdgroup_load(m[0], a);
	simdgroup_load(m[3], a + 64);
	simdgroup_load(p.m, a + 128);
	m[1] = m[3];
	simdgroup_store(m[1], o);
	simdgroup_store(p.m, o + 64);
}
