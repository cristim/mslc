// EXPECT: error interleave takes two uchar, ushort or uint values of one type
// ushort beside uint matches two overloads equally well.
#include <metal_stdlib>
using namespace metal;
kernel void k(device ulong* o [[buffer(0)]], device const uint* i [[buffer(1)]]) { o[0] = interleave(ushort(i[0]), i[1]); }
