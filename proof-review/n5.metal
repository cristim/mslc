// EXPECT error an element of an atomic pointer local taken from a member is not an ordinary value
#include <metal_stdlib>
using namespace metal;
struct S { device atomic_uint *n; };
kernel void s5(constant S &s [[buffer(0)]])
{ device atomic_uint *p = s.n; p[0] = 5; }
