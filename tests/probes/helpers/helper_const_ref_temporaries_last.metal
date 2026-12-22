// The object is read after a[1].n++, and its copy is filled after that: 312.
// EXPECT: valid
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m; uint rd(thread C &o, uint x) const { return n * 100u + o.n * 10u + x; } };
kernel void k(device uint *o [[buffer(0)]]) {
    C a[2] = { { 1u, 5u }, { 2u, 7u } };
    o[0] = a[1].rd(a[0], a[1].n++);
}
