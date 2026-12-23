// A pointer parameter takes an array, which "this" is not.
// EXPECT: error has to name a local array
#include <metal_stdlib>
using namespace metal;
struct Z {
    uint x;
    uint y;
    static uint p(thread Z *a) { a->y += 1u; return a->y; }
    thread uint &operator[](uint i) { x = p(this); return y; }
};
kernel void k(device uint *o [[buffer(0)]]) {
    Z a[2] = { { 1u, 5u }, { 2u, 7u } };
    a[1][1] = 50u;
    o[0] = a[1].x;
    o[1] = a[1].y;
}
