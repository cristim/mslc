// EXPECT: valid
// DISASM: OpCapability GroupNonUniform
// DISASM: BuiltIn SubgroupLocalInvocationId
// DISASM: BuiltIn LocalInvocationIndex
// DISASM: BuiltIn NumSubgroups
// DISASM-MATCH: OpBitwiseAnd %uint %[0-9A-Za-z_]+ %uint_3[0-9_]*
// DISASM-MATCH: OpShiftRightLogical %uint %[0-9A-Za-z_]+ %uint_2[0-9_]*
// DISASM-MATCH: OpIAdd %uint %[0-9A-Za-z_]+ %uint_3[0-9_]*
//
// The five quadgroup and dispatch attributes in one kernel, next to thread_index_in_threadgroup and the
// simdgroup ones that share their Input variables: each builtin is declared once.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* out [[buffer(0)]],
	uint gid [[thread_position_in_grid]],
	uint tl [[thread_index_in_threadgroup]],
	uint lane [[thread_index_in_simdgroup]],
	uint groups [[simdgroups_per_threadgroup]],
	uint ql [[thread_index_in_quadgroup]],
	uint qg [[quadgroup_index_in_threadgroup]],
	uint nq [[quadgroups_per_threadgroup]],
	uint dq [[dispatch_quadgroups_per_threadgroup]],
	uint ds [[dispatch_simdgroups_per_threadgroup]])
{
	out[gid] = tl + lane + groups + ql + qg + nq + dq + ds;
}
