// EXPECT: valid
// A function taking float3 is a conversion for a packed argument, so a template taking it exactly wins.
// DISASM-MATCH: OpConstant %int 2222
// DISASM-MATCH: OpConstant %int 3333
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> static int f(packed_vec<T, N> v) { return 2222; }
static int f(float3 v) { return 7; }
template <typename T> static int g(T v) { return 3333; }
static int g(float3 v) { return 8; }
kernel void k(device int* o [[buffer(0)]], device const packed_float3* p [[buffer(1)]]) {
  o[0] = f(p[0]) + g(p[0]);
}
