// EXPECT: error interleave takes two uchar, ushort or uint values of one type
// An int converts to each of uchar, ushort and uint alike: ambiguous.
#include <metal_stdlib>
using namespace metal;
kernel void k(device ulong* o [[buffer(0)]], device const uint* i [[buffer(1)]]) { o[0] = interleave(1, 2); }
