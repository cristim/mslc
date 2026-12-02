// EXPECT: valid
// DISASM: OpCapability GroupNonUniform
// DISASM: BuiltIn SubgroupLocalInvocationId
// DISASM: BuiltIn SubgroupId
// DISASM: BuiltIn SubgroupSize
// DISASM: BuiltIn NumSubgroups
// DISASM-NOT: Flat
//
// diffcheck: group * width + lane is the thread's index in its threadgroup on any subgroup size.
// The four simdgroup attributes are uint (or ushort) scalars that map onto Vulkan's subgroup builtins.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* out [[buffer(0)]],
	uint gid [[thread_position_in_grid]],
	uint lane [[thread_index_in_simdgroup]],
	uint group [[simdgroup_index_in_threadgroup]],
	uint width [[threads_per_simdgroup]],
	uint groups [[simdgroups_per_threadgroup]])
{
	out[gid] = group * width + lane + 0 * groups;
}
