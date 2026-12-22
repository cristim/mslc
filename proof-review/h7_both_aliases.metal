// EXPECT: error; the message should name an attribute the source has (thread_execution_width)
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]], uint a [[threads_per_simdgroup]], uint b [[thread_execution_width]]) { o[0] = a + b; }
