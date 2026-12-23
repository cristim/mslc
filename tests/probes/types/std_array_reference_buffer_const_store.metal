// EXPECT: error declared const
// A constant reference is not stored through.
#include <metal_stdlib>
using namespace metal;
struct S { array<uint, 4> v; };
kernel void k(constant S &s [[buffer(0)]]) { constant array<uint, 4> &r = s.v; r[0] = 1; }
