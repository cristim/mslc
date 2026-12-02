// EXPECT: valid
// DISASM: OpCapability GroupNonUniform
// DISASM: BuiltIn SubgroupLocalInvocationId
// DISASM: BuiltIn SubgroupSize
// DISASM: Flat
//
// Apple takes thread_index_in_simdgroup and threads_per_simdgroup in a fragment function too.
// Vulkan wants an integer fragment input Flat.
#include <metal_stdlib>
using namespace metal;
struct In { float4 position [[position]]; };
fragment float4 f(In in [[stage_in]], uint lane [[thread_index_in_simdgroup]], uint width [[threads_per_simdgroup]])
{
	return float4(float(lane), float(width), 0.0, 1.0);
}
