// EXPECT: valid
// DISASM: OpCapability GroupNonUniformQuad
// DISASM-MATCH: OpGroupNonUniformQuadBroadcast %float %uint_3[0-9_]* %[0-9]+ %uint_2
// DISASM-MATCH: OpGroupNonUniformQuadSwap %float %uint_3[0-9_]* %[0-9]+ %uint_0[0-9_]*
// DISASM-MATCH: OpGroupNonUniformQuadSwap %float %uint_3[0-9_]* %[0-9]+ %uint_1[0-9_]*
// DISASM-MATCH: OpGroupNonUniformQuadSwap %float %uint_3[0-9_]* %[0-9]+ %uint_2
// Values: diffcheck.py <this file> --grid 4 --local 4 matches Apple. quad_shuffle_xor with lane 1, 2 and 3 is the
// horizontal, vertical and diagonal swap; with 0 it is the value itself.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* data [[buffer(0)]], uint gid [[thread_position_in_grid]])
{
	float v = data[gid];
	data[gid] = quad_broadcast(v, ushort(2)) + quad_shuffle_xor(v, 1) + quad_shuffle_xor(v, ushort(2)) + quad_shuffle_xor(v, 3);
}
