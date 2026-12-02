// EXPECT: valid
// DISASM: OpCapability GroupNonUniformShuffleRelative
// DISASM-NO-MATCH: OpCapability GroupNonUniformShuffle$
// DISASM-MATCH: OpGroupNonUniformShuffleUp %float %uint_3[0-9_]* 
// DISASM-MATCH: OpGroupNonUniformShuffleDown %float %uint_3[0-9_]* 
// Compile only: a lane whose source is out of range has no defined value in Vulkan, and Apple's is not what
// the device returns, so a value comparison would measure that and nothing else (known-issues.md).
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* data [[buffer(0)]], uint gid [[thread_position_in_grid]])
{
	float v = data[gid];
	data[gid] = simd_shuffle_up(v, ushort(1)) + simd_shuffle_down(v, gid);
}
