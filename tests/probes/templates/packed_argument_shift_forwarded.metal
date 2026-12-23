// EXPECT: valid
// A shift of a packed vector is packed, through a plain T too.
// DISASM-MATCH: OpConstant %int 2222
// DISASM-NOT: OpConstant %int 1111
#include <metal_stdlib>
using namespace metal;
static int h(packed_int3 v) { return 2222; }
static int h(int3 v) { return 1111; }
template <typename T> static int w(T v) { return h(v); }
kernel void k(device int* o [[buffer(0)]]) {
  packed_int3 a(1);
  o[0] = w(a << 1);
}
