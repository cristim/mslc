// EXPECT: error needs a constant integer argument between 0 and 4294967295, found -1
// MSL 4.1 section 5.1.3: the value is a 32-bit size.
#include <metal_stdlib>
using namespace metal;
[[required_threads_per_threadgroup(4, -1, 1)]] kernel void k(device uint* d [[buffer(0)]]) { d[0] = 1; }
