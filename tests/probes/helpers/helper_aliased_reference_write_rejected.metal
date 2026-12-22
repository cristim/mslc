// C++ reads the written member, 2; a copy of the argument still holds 1 (cristim/mslc#574).
// EXPECT: error passes one object as "a" and as "b"
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m; };
uint wr(const thread C &a, thread C &b) { b.n += 1u; return a.n; }
kernel void k(device uint *o [[buffer(0)]]) {
    C c = { 1u, 5u };
    o[0] = wr(c, c);
}
