// The reference names a member that is written through the other parameter.
// EXPECT: error passes one object as "a" and as "b"
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m; };
uint el(const thread uint &a, thread C &b) { b.n += 1u; return a; }
kernel void k(device uint *o [[buffer(0)]]) {
    C c = { 1u, 5u };
    o[0] = el(c.n, c);
}
