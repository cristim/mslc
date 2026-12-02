// EXPECT: error [[threads_per_simdgroup]], which has to be a uint or ushort scalar
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* out [[buffer(0)]], int width [[threads_per_simdgroup]]) { out[0] = uint(width); }
