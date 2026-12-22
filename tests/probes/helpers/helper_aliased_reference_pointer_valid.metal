// The pointer writes another member: 1.
// EXPECT: valid
// DISASM-MATCH: (%[0-9]+) = OpLoad %[A-Za-z0-9_]+ %[0-9]+[^=%]+%[0-9]+ = OpFunctionCall %uint %[0-9]+ %[0-9]+ %[0-9]+[^ 0-9]
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m; };
uint pt(const thread C &a, thread C *b) { b->m += 1u; return a.n; }
kernel void k(device uint *o [[buffer(0)]]) {
    array<C, 2> c = { { { 1u, 5u }, { 2u, 7u } } };
    o[0] = pt(c[0], c);
}
