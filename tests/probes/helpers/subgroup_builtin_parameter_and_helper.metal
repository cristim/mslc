// EXPECT: valid
// A lane parameter and a helper that reads the lane use one variable, in the kernel that has the parameter and in the one that has not.
// DISASM-ENTRY-BUILTINS: k GlobalInvocationId, SubgroupLocalInvocationId
// DISASM-ENTRY-BUILTINS: j GlobalInvocationId, SubgroupLocalInvocationId
#include <metal_stdlib>
using namespace metal;
uint g(uint x) { return quad_shuffle_up(x, 1); }
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]], ushort l [[thread_index_in_simdgroup]]) {
  o[t] = g(o[t]) + l;
}
kernel void j(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  o[t] = g(o[t]);
}
