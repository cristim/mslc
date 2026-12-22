// The member the reference names is not the one written: 5.
// EXPECT: valid
// DISASM-MATCH: (%[0-9]+) = OpLoad %[A-Za-z0-9_]+ %[0-9]+[^=%]+%[0-9]+ = OpFunctionCall %uint %[0-9]+ %[0-9]+ %[0-9]+[^ 0-9]
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m; };
uint el(const thread uint &a, thread C &b) { b.n += 1u; return a; }
kernel void k(device uint *o [[buffer(0)]]) {
    C c = { 1u, 5u };
    o[0] = el(c.m, c);
}
