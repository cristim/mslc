// EXPECT: valid
// The interface lists the variables in id order, not in the order of pointers in memory.
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "k" %gl_GlobalInvocationID %[0-9]+ %SubgroupSize %SubgroupLocalInvocationId
#include <metal_stdlib>
using namespace metal;
uint s(uint x) { return uint(simd_ballot(x>0).all()); }
template<typename T> T l(T x) { return quad_shuffle_up(x,1); }
kernel void k(device uint*o [[buffer(0)]], uint t [[thread_position_in_grid]]) { o[t]=s(o[t])+l(o[t]); }
