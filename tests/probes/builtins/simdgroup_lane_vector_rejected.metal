// EXPECT: error [[thread_index_in_simdgroup]], which has to be a uint or ushort scalar
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* out [[buffer(0)]], uint2 lane [[thread_index_in_simdgroup]]) { out[0] = lane.x; }
