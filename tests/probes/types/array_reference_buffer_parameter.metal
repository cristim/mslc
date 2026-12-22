// EXPECT: valid
// MSL 2.8, 4: "T (&a)[N]" in constant and device memory binds as the pointer does, sizeof is the array's (7 elements
// here: 16 / 4 + 3 and 2 * 8 / 4 + 5), and a helper takes it as a reference or a pointer.
// DISASM: OpTypeArray %uint %uint_7
// DISASM: OpTypeArray %uint %uint_9
// REFLECT: "metal_index": 1
// REFLECT: "name": "a"
#include <metal_stdlib>
using namespace metal;
struct S { uint x; float y; };
static uint ref(constant uint (&a)[4]) { uint p[sizeof(a) / 4 + 3] = { a[3] }; return p[0]; }
static uint ptr(constant uint *a) { return a[1]; }
static void put(device S (&s)[2]) { s[1].x = sizeof(s); }
kernel void k(device uint *o [[buffer(0)]], constant uint (&a)[4] [[buffer(1)]], device S (&s)[2] [[buffer(2)]]) {
  uint q[sizeof(s) / 4 + 5] = { s[1].x };
  put(s);
  o[0] = a[2] + ref(a) + ptr(a) + q[0] + (&s[0])->x;
}
