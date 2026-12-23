// EXPECT: valid
// C++17 [over.ics.scs]: a threadgroup pointer parameter is a pointer whatever array the caller passed, so the
// reference to an array is not viable for it.
// DISASM: OpConstant %int 11
// DISASM-NOT: OpConstant %int 33
#include <metal_stdlib>
using namespace metal;
static uint h(threadgroup uint (&a)[3]) { return 33; }
template <typename T> static uint h(threadgroup T *a) { return 11; }
static uint g(threadgroup uint *a) { return h(a); }
kernel void k(device uint *o [[buffer(0)]]) {
  threadgroup uint x[3];
  o[0] = g(x);
}
