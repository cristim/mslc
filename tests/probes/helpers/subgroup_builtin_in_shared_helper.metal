// EXPECT: valid
// A helper is emitted once per stage, and both kernels that reach it list what it reads; a kernel that does not reach it lists nothing.
// DISASM-ENTRY-BUILTINS: k GlobalInvocationId, SubgroupLocalInvocationId
// DISASM-ENTRY-BUILTINS: j GlobalInvocationId, SubgroupLocalInvocationId
// DISASM-ENTRY-BUILTINS: n GlobalInvocationId
#include <metal_stdlib>
using namespace metal;
uint g(uint x) { return quad_broadcast(x, 1); }
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  o[t] = g(o[t]);
}
kernel void j(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  o[t] = g(o[t]) + 1u;
}
kernel void n(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  o[t] = o[t] + 2u;
}
