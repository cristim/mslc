// EXPECT: error interleave takes two uchar, ushort or uint values of one type
// MSL 6.4 lists no signed pair.
#include <metal_stdlib>
using namespace metal;
kernel void k(device ulong* o [[buffer(0)]], device const uint* i [[buffer(1)]]) { o[0] = interleave(int(i[0]), int(i[1])); }
