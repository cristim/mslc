// EXPECT: error deinterleave takes one ushort, uint or ulong
// MSL 6.4 lists no uchar input.
#include <metal_stdlib>
using namespace metal;
kernel void k(device ulong* o [[buffer(0)]], device const uint* i [[buffer(1)]]) { o[0] = deinterleave(uchar(i[0])).x; }
