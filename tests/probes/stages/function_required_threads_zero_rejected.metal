// EXPECT: error invalid value for 'required_threads_per_threadgroup' attribute
// MSL 4.1 section 5.1.3. A threadgroup has at least one thread.
#include <metal_stdlib>
using namespace metal;
[[required_threads_per_threadgroup(4, 0, 1)]] kernel void a(device int* d [[buffer(0)]]) { d[0] = 1; }
