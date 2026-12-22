// Another object as the argument, and a write before which nothing is read: 1 and 2.
// EXPECT: valid
// DISASM-CAPTURE: (%[0-9]+) = OpLoad %[A-Za-z0-9_]+ (%[0-9]+)[^=%]+%[0-9]+ = OpFunctionCall %uint
// DISASM-MATCH-CAPTURED: OpFunctionCall %uint %[0-9]+ $1 $2[^ 0-9]
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m;
    uint rd(thread C &b) const { b.m += 1u; return n; } };
uint after(const thread C &a, thread C &b) { uint s = a.n; b.n += 1u; return s + b.n - 1u; }
kernel void k(device uint *o [[buffer(0)]]) {
    C c = { 1u, 5u };
    C d = { 2u, 7u };
    o[0] = c.rd(c);
    o[1] = after(c, c);
}
