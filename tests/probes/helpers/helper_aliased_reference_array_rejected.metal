// An unknown index may name any element.
// EXPECT: error passes one object as "a" and as "b"
#include <metal_stdlib>
using namespace metal;
uint ar(const thread array<uint, 3> &a, thread array<uint, 3> &b) {
    uint s = 0u;
    for (uint i = 0u; i < 3u; ++i) { b[i] += 1u; s += a[i]; }
    return s;
}
kernel void k(device uint *o [[buffer(0)]]) {
    array<uint, 3> a = { { 1u, 2u, 3u } };
    o[0] = ar(a, a);
}
