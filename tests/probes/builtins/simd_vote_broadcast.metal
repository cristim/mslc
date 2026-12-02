// EXPECT: valid
// DISASM: OpCapability GroupNonUniformVote
// DISASM: OpCapability GroupNonUniformBallot
// DISASM-MATCH: OpGroupNonUniformAll %bool %uint_3
// DISASM-MATCH: OpGroupNonUniformAny %bool %uint_3
// DISASM-MATCH: OpGroupNonUniformElect %bool %uint_3
// DISASM-MATCH: OpGroupNonUniformBroadcast %float %uint_3
// DISASM-MATCH: OpGroupNonUniformBroadcastFirst %float %uint_3
//
// A numeric argument to simd_all and simd_any counts as it does in an if, and the broadcast lane is any
// value that converts to a lane number.
// Values: diffcheck.py <this file> --grid 4 --local 4 matches Apple.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* data [[buffer(0)]], uint gid [[thread_position_in_grid]])
{
	float v = data[gid];
	bool all = simd_all(v > 0.0f);
	bool any = simd_any(gid);
	data[gid] = simd_broadcast(v, ushort(3)) + simd_broadcast_first(v)
		+ ((all && any && simd_is_first()) ? 1.0f : 0.0f);
}
