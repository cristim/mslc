// A later argument writes what the reference names: C++ gives 21, the copy 11.
// EXPECT: error writes the object passed as "a" while it evaluates a later argument
#include <metal_stdlib>
using namespace metal;
uint f(const thread array<uint, 2> &a, uint b) { return a[0] * 10u + b; }
kernel void k(device uint *o [[buffer(0)]]) {
    array<uint, 2> a = { { 1u, 2u } };
    o[0] = f(a, a[0]++);
}
