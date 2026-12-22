// EXPECT error (a function constant is not a constant expression for the required size)
#include <metal_stdlib>
using namespace metal;
constant uint width [[function_constant(0)]];
[[required_threads_per_threadgroup(width, 1, 1)]] kernel void k(device uint* d [[buffer(0)]]) { d[0] = 1; }
