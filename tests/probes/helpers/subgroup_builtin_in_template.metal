// EXPECT: valid
// A function template is lowered where it is called, after OpEntryPoint: the lane it reads is still in the interface.
// DISASM-ENTRY-BUILTINS: k GlobalInvocationId, SubgroupLocalInvocationId
#include <metal_stdlib>
using namespace metal;
template<ushort M> uint g(uint x) { return quad_shuffle_and_fill_up(x, x, 1, M); }
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  o[t] = g<4>(o[t]);
}
