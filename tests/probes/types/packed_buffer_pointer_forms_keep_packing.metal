// EXPECT: valid
// MSL 2.2.3, C++17 [over.ics.scs]: the same forms between pointers of one packing, the packed overload through a
// forwarded pointer (22), and a cast, which is what the program asks for.
// DISASM: OpConstant %int 22
// DISASM-NOT: OpConstant %int 11
#include <metal_stdlib>
using namespace metal;
static uint f(device uint3 *a) { return 11; }
static uint f(device packed_uint3 *a) { return 22; }
static uint h(device uint3 *a) { return a[1][0]; }
static uint g(device packed_uint3 *a) {
  device packed_uint3 *p = a;
  device packed_uint3 *q = a + 1;
  p = q;
  return f(a) + f(a + 1) + f(&a[1]) + f(p) + h((device uint3 *)a);
}
kernel void k(device uint *o [[buffer(0)]], device packed_uint3 *w [[buffer(1)]]) { o[0] = g(w); }
