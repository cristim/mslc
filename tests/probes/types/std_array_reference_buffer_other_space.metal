// EXPECT: error is not in the address space
// A thread reference does not bind a device array.
#include <metal_stdlib>
using namespace metal;
struct S { array<uint, 4> v; };
kernel void k(device S *s [[buffer(0)]]) { thread array<uint, 4> &r = s->v; r[0] = 1; }
