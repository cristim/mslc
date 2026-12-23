// EXPECT: valid
// MSL 2.12.1.3, C++17: sizeof of a referenced array in a template is the array's, with the length deduced or written, in a helper
// and in an entry point's own parameter (bounds 12 / 4 + 4 and 4 + 4 + 5).
// DISASM: OpTypeArray %uint %uint_7
// DISASM: OpTypeArray %uint %uint_13
#include <metal_stdlib>
using namespace metal;
template <typename T, uint K>
static uint f(thread T (&a)[K]) { uint p[sizeof(a) / 4 + 4] = { a[0] }; return p[0]; }
template <uint K>
static uint g(constant uint (&a)[K]) { uint p[sizeof(a) / sizeof(a[0]) + K + 5] = { a[0] }; return p[0]; }
kernel void k(device uint *o [[buffer(0)]], constant uint (&b [[buffer(1)]])[4]) {
  uint x[3] = { 1, 2, 3 };
  o[0] = f(x) + g<4>(b);
}
