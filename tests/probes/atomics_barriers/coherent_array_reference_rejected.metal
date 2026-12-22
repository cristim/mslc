// EXPECT: error the reference "x" is bound to coherent memory
// An element of an array<T, N> member keeps the qualifier of the struct it is in.
#include <metal_stdlib>
using namespace metal;
struct S { array<uint, 4> v; };
kernel void k(coherent device S *s [[buffer(0)]]) {
    device uint &x = s->v[1];
    x = 1;
}
