// EXPECT: valid
// An auto of a packed member, or of a member function that returns a packed vector, is packed.
// DISASM-MATCH: OpConstant %int 2222
// DISASM-NOT: OpConstant %int 1111
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> static int f(vec<T, N> v) { return 1111; }
template <typename T, int N> static int f(packed_vec<T, N> v) { return 2222; }
struct V { packed_float3 p; packed_float3 get() const { return p; } };
kernel void k(device int* o [[buffer(0)]], device const V* v [[buffer(1)]]) {
  V s; s.p = v[0].p;
  auto a = v[0].p;
  auto b = s.get();
  o[0] = f(a) + f(b);
}
