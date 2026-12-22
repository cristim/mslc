// In an operator[] inlined on an element, *this is inside the array, so it is copied: 7 and 50.
// EXPECT: valid
#include <metal_stdlib>
using namespace metal;
struct Z { uint x; uint y;
    static uint n(const thread Z &a, thread Z &b) { b.y += 1u; return a.y; }
    thread uint &operator[](uint i) { Z t = { 0u, 0u }; x = n(*this, t); return y; } };
kernel void k(device uint *o [[buffer(0)]]) {
    Z a[2] = { { 1u, 5u }, { 2u, 7u } };
    a[1][1] = 50u;
    o[0] = a[1].x;
    o[1] = a[1].y;
}
