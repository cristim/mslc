// EXPECT: valid
// Through a helper, an overload and a nested template; SubgroupSize (a vote's all()) as well as the lane.
// DISASM-ENTRY-BUILTINS: k GlobalInvocationId, SubgroupLocalInvocationId, SubgroupSize
#include <metal_stdlib>
using namespace metal;
template<typename T> T inner(T x) { return quad_shuffle_up(x, 1) + T(simd_ballot(x > 0).all()); }
template<typename T> T pick(T x, T y) { return inner(x) + y; }
template<typename T> T pick(T x) { return inner(x); }
uint outer(uint x) { return pick(x) + pick(x, x); }
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  o[t] = outer(o[t]);
}
