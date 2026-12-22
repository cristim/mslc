// EXPECT: valid
// Through a member function template.
// DISASM-ENTRY-BUILTINS: k GlobalInvocationId, SubgroupLocalInvocationId
#include <metal_stdlib>
using namespace metal;
struct S { template<typename T> T f(T x) const { return quad_shuffle_up(x, 1); } };
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  S s;
  o[t] = s.f(o[t]);
}
