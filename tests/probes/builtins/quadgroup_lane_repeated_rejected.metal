// EXPECT: error repeats [[thread_index_in_quadgroup]], which a function takes once
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* out [[buffer(0)]], uint a [[thread_index_in_quadgroup]], uint b [[thread_index_in_quadgroup]]) { out[0] = a + b; }
