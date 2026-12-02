// EXPECT: valid
// DISASM: OpCapability GroupNonUniformArithmetic
// DISASM-MATCH: OpGroupNonUniformFAdd %float %uint_3[0-9_]* Reduce
// DISASM-MATCH: OpGroupNonUniformFMax %float %uint_3[0-9_]* Reduce
// DISASM-MATCH: OpGroupNonUniformFMin %float %uint_3[0-9_]* Reduce
// DISASM-MATCH: OpGroupNonUniformFMul %float %uint_3[0-9_]* Reduce
// DISASM-MATCH: OpGroupNonUniformFAdd %float %uint_3[0-9_]* ExclusiveScan
// DISASM-MATCH: OpGroupNonUniformFAdd %float %uint_3[0-9_]* InclusiveScan
// DISASM-MATCH: OpGroupNonUniformFMul %float %uint_3[0-9_]* InclusiveScan
// DISASM-NOT: OpCapability GroupNonUniformBallot
//
// The reductions and scans run over the Subgroup scope (3), Metal's simdgroup.
// Values: diffcheck.py <this file> --grid 4 --local 4 matches Apple (lavapipe's subgroup is narrower than 32,
// so a wider grid sums over different lanes). Apple's first lane of an exclusive float sum is -0.0 and
// Vulkan's is +0.0, so the probe adds 0.0f to it.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* data [[buffer(0)]], uint gid [[thread_position_in_grid]])
{
	float v = data[gid];
	data[gid] = simd_sum(v) + simd_max(v) + simd_min(v) + simd_product(v)
		+ (simd_prefix_exclusive_sum(v) + 0.0f) + simd_prefix_inclusive_sum(v) + simd_prefix_inclusive_product(v);
}
