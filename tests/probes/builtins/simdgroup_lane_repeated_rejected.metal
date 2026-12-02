// EXPECT: error repeats [[thread_index_in_simdgroup]]
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* out [[buffer(0)]], uint a [[thread_index_in_simdgroup]], uint b [[thread_index_in_simdgroup]]) { out[0] = a + b; }
