// A member of such a "this" is copied in and out like any member: 9 and 50.
// EXPECT: valid
#include <metal_stdlib>
using namespace metal;
struct Z {
    uint x;
    uint y;
    static uint n(thread uint &a) { a += 1u; return a; }
    thread uint &operator[](uint i) { x = n(this->y); x = n(y); return y; }
};
kernel void k(device uint *o [[buffer(0)]]) {
    Z a[2] = { { 1u, 5u }, { 2u, 7u } };
    a[1][1] = 50u;
    o[0] = a[1].x;
    o[1] = a[1].y;
}
