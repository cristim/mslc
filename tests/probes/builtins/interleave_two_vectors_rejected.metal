// EXPECT: error interleave takes two uchar, ushort or uint values of one type
// The two-operand form takes scalars.
#include <metal_stdlib>
using namespace metal;
kernel void k(device ulong* o [[buffer(0)]], device const uint* i [[buffer(1)]]) { o[0] = interleave(uint2(i[0]), uint2(i[1])); }
