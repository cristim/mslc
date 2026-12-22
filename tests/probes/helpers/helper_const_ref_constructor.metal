// A constructor given one object twice: 2.
// EXPECT: valid
// DISASM-NO-MATCH: OpFunctionParameter %_struct_[0-9]+
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m; };
struct E { uint n;
    E(const thread C &q, thread C &w) { w.n += 1u; n = q.n; } };
kernel void k(device uint *o [[buffer(0)]]) {
    C c = { 1u, 5u };
    E e(c, c);
    o[0] = e.n;
}
