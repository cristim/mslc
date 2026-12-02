// EXPECT: valid
// DISASM-MATCH: OpGroupNonUniformIAdd %int
// DISASM-MATCH: OpGroupNonUniformSMax %int
// DISASM-MATCH: OpGroupNonUniformSMin %int
// DISASM-MATCH: OpGroupNonUniformUMax %uint
// DISASM-MATCH: OpGroupNonUniformUMin %uint
// DISASM-MATCH: OpGroupNonUniformIMul %uint
// DISASM-MATCH: OpGroupNonUniformBitwiseAnd %uint
// DISASM-MATCH: OpGroupNonUniformBitwiseOr %uint
// DISASM-MATCH: OpGroupNonUniformBitwiseXor %uint
// DISASM-MATCH: OpGroupNonUniformIAdd %v2uint
// DISASM-MATCH: OpGroupNonUniformIMul %uint %uint_3[0-9_]* ExclusiveScan
// Values: diffcheck.py <this file> --grid 4 --local 4 matches Apple.
#include <metal_stdlib>
using namespace metal;
kernel void k(device int* data [[buffer(0)]], device uint* udata [[buffer(1)]], uint gid [[thread_position_in_grid]])
{
	int s = data[gid];
	uint u = udata[gid];
	data[gid] = simd_sum(s) + simd_max(s) + simd_min(s);
	udata[gid] = simd_max(u) + simd_min(u) + simd_prefix_exclusive_product(u)
		+ simd_and(u) + simd_or(u) + simd_xor(u) + simd_sum(uint2(u, u)).y;
}
