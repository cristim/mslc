// EXPECT: error 'max_total_threads_per_threadgroup' cannot appear more than once
#include <metal_stdlib>
using namespace metal;
template <typename T> [[kernel, max_total_threads_per_threadgroup(0)]] [[max_total_threads_per_threadgroup(8)]]
void k(device T* x [[buffer(0)]]) { x[0] = T(1); }
template [[host_name("k_int")]] kernel void k<int>(device int*);
