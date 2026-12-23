// EXPECT: error is const
// A const array is not passed to be written.
#include <metal_stdlib>
using namespace metal;
struct S { array<uint, 4> v; };
static void put(device array<uint, 4> &r) { r[0] = 1; }
kernel void k(const device S *s [[buffer(0)]]) { put(s->v); }
