// EXPECT: error the reference "x" is bound to coherent memory
// array<T, N> keeps the qualifier written before it.
#include <metal_stdlib>
using namespace metal;
struct S { array<uint, 4> v; };
kernel void k(coherent device S *s [[buffer(0)]]) {
    coherent device array<uint, 4> &r = s->v;
    device uint &x = r[1];
    x = 1;
}
