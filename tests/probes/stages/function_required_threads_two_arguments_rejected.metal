// EXPECT: error between the three arguments of [[required_threads_per_threadgroup]]
// MSL 4.1 section 5.1.3. The size has three parts.
#include <metal_stdlib>
using namespace metal;
[[required_threads_per_threadgroup(4, 2)]] kernel void a(device int* d [[buffer(0)]]) { d[0] = 1; }
