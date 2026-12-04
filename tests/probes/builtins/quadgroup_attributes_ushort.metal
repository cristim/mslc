// EXPECT: valid
// DISASM: BuiltIn SubgroupLocalInvocationId
// DISASM-NOT: OpCapability Int16
//
// All five take ushort, as long as they agree; ushort is lowered as a 32-bit value, so no Int16 capability.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* out [[buffer(0)]],
	uint gid [[thread_position_in_grid]],
	ushort ql [[thread_index_in_quadgroup]],
	ushort qg [[quadgroup_index_in_threadgroup]],
	ushort nq [[quadgroups_per_threadgroup]],
	ushort dq [[dispatch_quadgroups_per_threadgroup]],
	ushort ds [[dispatch_simdgroups_per_threadgroup]])
{
	out[gid] = uint(ql) + uint(qg) + uint(nq) + uint(dq) + uint(ds);
}
