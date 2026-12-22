// The other argument is a pointer into the array the reference names an element of.
// EXPECT: error passes one object as "a" and as "b"
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m; };
uint pt(const thread C &a, thread C *b) { b->n += 1u; return a.n; }
kernel void k(device uint *o [[buffer(0)]]) {
    array<C, 2> c = { { { 1u, 5u }, { 2u, 7u } } };
    o[0] = pt(c[0], c);
}
