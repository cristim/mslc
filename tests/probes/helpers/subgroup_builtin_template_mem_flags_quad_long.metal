// EXPECT: valid
// A template that takes mem_flags and shuffles a ulong among the quad is lowered after OpEntryPoint: the lane it reads is still listed.
// DISASM: OpControlBarrier
// DISASM-ENTRY-BUILTINS: k GlobalInvocationId, SubgroupLocalInvocationId
#include <metal_stdlib>
using namespace metal;
template<typename T> T f(T x, mem_flags flags) { threadgroup_barrier(flags); return quad_shuffle_up(x, 1); }
kernel void k(device ulong* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  o[t] = f(o[t], mem_flags::mem_threadgroup);
}
