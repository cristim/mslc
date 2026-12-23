// EXPECT: valid
// MSL 2.12.1.3, C++17 [temp.deduct.call], [over.ics.scs]: a pointer parameter is a pointer whatever array the caller
// passed, so one g called on arrays of two lengths, a + n, &a[i] and rows take the pointer (C++ prints 11 for each,
// and 3 from the arrays themselves), and no length is deduced from it.
// DISASM: OpConstant %int 11
// DISASM-NOT: OpConstant %int 33
// DISASM-NOT: OpConstant %int 44
#include <metal_stdlib>
using namespace metal;
static uint h(thread uint (&a)[3], int v) { return 33; }
static uint h(thread uint *a, uint v) { return 11; }
template <uint N> static uint n(thread uint (&a)[N]) { return 44; }
template <typename T> static uint n(thread T *a) { return 11; }
static uint rows(thread uint (&a)[2][3]) { return 33; }
static uint rows(const thread uint a[2][3]) { return 11; }
static uint d(device uint (&a)[4]) { return 44; }
static uint d(device uint *a) { return 11; }
static uint g(thread uint *a) { return h(a, 1) + n(a); }
static uint g2(thread uint a[2][3]) { return rows(a); }
kernel void k(device uint *o [[buffer(0)]], device uint (&b [[buffer(1)]])[4]) {
  uint x[3] = { 1, 2, 3 };
  uint y[4] = { 1, 2, 3, 4 };
  uint m[2][3] = { { 1, 2, 3 }, { 4, 5, 6 } };
  o[0] = g(x) + g(y) + g2(m) + d(b + 1) + d(&b[2]);
}
