// EXPECT: valid
// DISASM: OpCapability GroupNonUniformShuffle
// DISASM: OpCapability GroupNonUniformBallot
// DISASM-MATCH: OpGroupNonUniformShuffle %float %uint_3[0-9_]* 
// DISASM-MATCH: OpGroupNonUniformShuffleXor %float %uint_3[0-9_]* 
// DISASM-MATCH: OpGroupNonUniformBallot %v4uint %uint_3[0-9_]* 
// Values: diffcheck.py <this file> --grid 4 --local 4 matches Apple. Apple declares ballot's result as simd_vote,
// which converts to ulong only explicitly, so the probe writes ulong(simd_ballot(..)).
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* data [[buffer(0)]], device ulong* masks [[buffer(1)]], uint gid [[thread_position_in_grid]])
{
	float v = data[gid];
	data[gid] = simd_shuffle(v, ushort(gid ^ 1)) + simd_shuffle_xor(v, ushort(1));
	masks[gid] = ulong(simd_ballot(v > 1.0f));
}
