// EXPECT: error deinterleave takes one ushort, uint or ulong
// An int converts to ushort, uint and ulong alike: ambiguous.
#include <metal_stdlib>
using namespace metal;
kernel void k(device ulong* o [[buffer(0)]], device const uint* i [[buffer(1)]]) { o[0] = deinterleave(7).x; }
