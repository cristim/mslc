// EXPECT: valid
// Each stage has its own variable, Flat in the fragment one.
// DISASM-ENTRY-BUILTINS: k GlobalInvocationId, SubgroupLocalInvocationId
// DISASM-ENTRY-BUILTINS: f FragCoord, SubgroupLocalInvocationId
#include <metal_stdlib>
using namespace metal;
template<typename T> T g(T x) { return quad_shuffle_up(x, 1); }
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  o[t] = g(o[t]);
}
fragment float4 f(float4 p [[position]]) {
  return float4(g(p.x));
}
