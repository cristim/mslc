// EXPECT: error interleave takes two uchar, ushort or uint values of one type
// mslc converts neither operand, as for mulhi(uint, int).
#include <metal_stdlib>
using namespace metal;
kernel void k(device ulong* o [[buffer(0)]], device const uint* i [[buffer(1)]]) { o[0] = interleave(i[0], 5); }
