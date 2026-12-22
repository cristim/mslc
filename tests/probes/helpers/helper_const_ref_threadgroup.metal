// An object in threadgroup memory is copied for the reference: 1.
// EXPECT: valid
// DISASM-NO-MATCH: OpFunctionParameter %_struct_[0-9]+
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m; };
uint wr(const thread C &a, thread C &b) { b.n += 1u; return a.n; }
kernel void k(device uint *o [[buffer(0)]]) {
    threadgroup C g;
    g.n = 1u;
    g.m = 5u;
    C c = { 1u, 5u };
    o[0] = wr(g, c);
}
