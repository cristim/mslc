// EXPECT: valid
// MSL 2.12.1.3, C++17: a helper's reference to a thread or threadgroup array, also of two dimensions, writes the caller's array
// and passes it on; sizeof is 24 (the array bound is 24 / 4 + 5).
// DISASM: OpTypeArray %uint %uint_11
// DISASM: OpFunctionCall
#include <metal_stdlib>
using namespace metal;
static void set(thread uint (&a)[2][3]) { uint p[sizeof(a) / 4 + 5] = { 1 }; a[1][2] = p[0]; }
static void on(thread uint (&a)[2][3]) { set(a); }
static uint tg(threadgroup uint (&a)[4]) { return a[3]; }
kernel void k(device uint *o [[buffer(0)]]) {
  uint m[2][3] = { { 1, 2, 3 }, { 4, 5, 6 } };
  threadgroup uint w[4];
  w[3] = 1;
  on(m);
  o[0] = m[1][2] + tg(w);
}
