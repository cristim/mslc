// EXPECT valid (master accepts it: the template is never instantiated)
#include <metal_stdlib>
using namespace metal;
template <typename T, uint N> [[kernel, max_total_threads_per_threadgroup(N)]] void k(device T* x [[buffer(0)]]) { x[0] = T(1); }
kernel void b(device int* d [[buffer(0)]]) { d[0] = 1; }
