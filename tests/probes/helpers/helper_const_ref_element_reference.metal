// A reference bound to an element is an address inside the array, so it is copied: 16.
// EXPECT: valid
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m; };
uint wr(const thread C &a, thread C &b) { b.n += 1u; return a.n * 10u + b.n; }
kernel void k(device uint *o [[buffer(0)]]) {
    C c[2] = { { 1u, 5u }, { 1u, 7u } };
    C d = { 5u, 0u };
    thread C &r = c[1];
    o[0] = wr(r, d);
}
