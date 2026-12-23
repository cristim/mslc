// EXPECT: error only applies to kernel functions
// MSL 4.1 section 5.1.3. The attribute is for kernels.
#include <metal_stdlib>
using namespace metal;
[[required_threads_per_threadgroup(4, 1, 1)]] vertex float4 v() { return float4(0.0f); }
