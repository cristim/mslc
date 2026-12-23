// EXPECT: error attribute 'required_threads_per_threadgroup' cannot appear more than once
// MSL 4.1 section 5.1.3. One kernel has one size.
#include <metal_stdlib>
using namespace metal;
[[required_threads_per_threadgroup(4, 1, 1)]] [[required_threads_per_threadgroup(8, 1, 1)]]
kernel void a(device int* d [[buffer(0)]]) { d[0] = 1; }
