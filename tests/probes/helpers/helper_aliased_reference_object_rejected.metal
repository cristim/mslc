// The object of a const member function is a const reference too.
// EXPECT: error passes one object as the object it is called on and as "b"
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m;
    uint rd(thread C &b) const { b.n += 1u; return n; } };
kernel void k(device uint *o [[buffer(0)]]) {
    C c = { 1u, 5u };
    o[0] = c.rd(c);
}
