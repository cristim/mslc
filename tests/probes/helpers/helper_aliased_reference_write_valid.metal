// Another object, and one object of which only another member is written: 1 and 1.
// EXPECT: valid
// DISASM-CAPTURE: (%[0-9]+) = OpLoad %[A-Za-z0-9_]+ (%[0-9]+)[^=%]+%[0-9]+ = OpFunctionCall %uint
// DISASM-MATCH-CAPTURED: OpFunctionCall %uint %[0-9]+ $1 $2[^ 0-9]
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m; };
uint wr(const thread C &a, thread C &b) { b.n += 1u; return a.n; }
uint wm(const thread C &a, thread C &b) { b.m += 1u; return a.n; }
kernel void k(device uint *o [[buffer(0)]]) {
    C c = { 1u, 5u };
    C d = { 2u, 7u };
    o[0] = wm(c, c);
    o[1] = wr(c, d);
}
