// EXPECT: valid
// A member function template result carries its packing (calledType since #257).
// DISASM-MATCH: OpConstant %int 2222
// DISASM-NOT: OpConstant %int 1111
#include <metal_stdlib>
using namespace metal;
struct S { int a; template <typename U> U same(U u) const { return u; } };
static int h(packed_float3 v) { return 2222; }
static int h(float3 v) { return 1111; }
template <typename T> static int w(T v) { return h(v); }
kernel void k(device int* o [[buffer(0)]]) {
  S s; s.a = 1;
  o[0] = w(s.same(packed_float3(1.0f)));
}
