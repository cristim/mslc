// EXPECT: valid
// DISASM: OpCapability Int16
// DISASM-MATCH: OpGroupNonUniformIAdd %ushort
// DISASM-MATCH: OpGroupNonUniformUMax %v3uchar
// DISASM-MATCH: OpGroupNonUniformFAdd %half
// Values: diffcheck.py <this file> --grid 4 --local 4 matches Apple.
#include <metal_stdlib>
using namespace metal;
kernel void k(device ushort* o [[buffer(0)]], device half* h [[buffer(1)]], uint gid [[thread_position_in_grid]])
{
	ushort s = o[gid];
	o[gid] = simd_sum(s) + ushort(simd_max(uchar3(s)).x);
	h[gid] = simd_sum(h[gid]);
}
