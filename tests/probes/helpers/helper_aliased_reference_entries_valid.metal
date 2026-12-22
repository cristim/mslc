// No entry point passes one object twice.
// EXPECT: valid
// DISASM-MATCH: (%[0-9]+) = OpLoad %[A-Za-z0-9_]+ %[0-9]+[^=%]+%[0-9]+ = OpFunctionCall %uint %[0-9]+ %[0-9]+ %[0-9]+[^ 0-9]
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m; };
uint wr(const thread C &a, thread C &b) { b.n += 1u; return a.n; }
kernel void k(device uint *o [[buffer(0)]]) {
    C c = { 1u, 5u };
    C d = { 2u, 7u };
    o[0] = wr(c, d);
}
kernel void k2(device uint *o [[buffer(0)]]) {
    C c = { 1u, 5u };
    C d = { 2u, 7u };
    o[0] = wr(d, c);
}
