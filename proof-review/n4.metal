// EXPECT error an element of an atomic pointer is not an ordinary value
#include <metal_stdlib>
using namespace metal;
struct S { device atomic_uint *n; };
kernel void s4(constant S &s [[buffer(0)]], device uint *o [[buffer(1)]])
{ o[0] = (s.n + 1)[0]; }
