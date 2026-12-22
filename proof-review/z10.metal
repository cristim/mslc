// EXPECT error (a negative size)
#include <metal_stdlib>
using namespace metal;
[[required_threads_per_threadgroup(4, -1, 1)]] kernel void k(device uint* d [[buffer(0)]]) { d[0] = 1; }
