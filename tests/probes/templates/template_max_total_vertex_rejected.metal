// EXPECT: error only applies to kernel functions
#include <metal_stdlib>
using namespace metal;
template <typename T> [[vertex, max_total_threads_per_threadgroup(8)]] float4 v(constant T* x [[buffer(0)]]) { return float4(x[0]); }
template [[host_name("v_float")]] vertex float4 v<float>(constant float*);
