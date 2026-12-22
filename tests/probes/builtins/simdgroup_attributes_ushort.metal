// EXPECT: valid
// DISASM: BuiltIn SubgroupLocalInvocationId
// DISASM: OpCapability Int16
//
// All four attributes take ushort, as long as they agree; each is a 16-bit value, so that it promotes to int (MSL 3.1).
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* out [[buffer(0)]],
	uint gid [[thread_position_in_grid]],
	ushort lane [[thread_index_in_simdgroup]],
	ushort group [[simdgroup_index_in_threadgroup]],
	ushort width [[threads_per_simdgroup]],
	ushort groups [[simdgroups_per_threadgroup]])
{
	out[gid] = uint(lane) + uint(group) + uint(width) + uint(groups);
}
