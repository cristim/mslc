// A local reference to *this beside it is the same object.
// EXPECT: error passes the same variable through two reference parameters
#include <metal_stdlib>
using namespace metal;
struct Z {
    uint x;
    uint y;
    static uint m(thread Z &a, thread Z &b) { a.y += 1u; return b.y; }
    thread uint &operator[](uint i) { thread Z &r = *this; x = m(r, *this); return y; }
};
kernel void k(device uint *o [[buffer(0)]]) {
    Z a[2] = { { 1u, 5u }, { 2u, 7u } };
    a[1][1] = 50u;
    o[0] = a[1].x;
    o[1] = a[1].y;
}
