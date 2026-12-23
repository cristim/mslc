// EXPECT: error deinterleave takes one ushort, uint or ulong
// The input is a scalar.
#include <metal_stdlib>
using namespace metal;
kernel void k(device ulong* o [[buffer(0)]], device const uint* i [[buffer(1)]]) { o[0] = deinterleave(uint2(i[0])).x; }
