// EXPECT: valid
// DISASM-MATCH: OpTypeArray %float %uint_64
// <metal_simdgroup_matrix> alone reads as <metal_stdlib>, as Apple takes it: the matrix types are declared.
#include <metal_simdgroup_matrix>
using namespace metal;
kernel void metal_simdgroup_matrix_include_accepted(device float* a [[buffer(0)]])
{
	simdgroup_float8x8 m;
	simdgroup_load(m, a);
	simdgroup_store(m, a + 64);
}
