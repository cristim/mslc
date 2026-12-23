// EXPECT: error invalid value for max_total_threads_per_threadgroup
// MSL 4.1 section 5.1.3: evaluated at the instantiation, where the parameter is zero.
#include <metal_stdlib>
using namespace metal;
template <typename T, uint N> [[kernel, max_total_threads_per_threadgroup(N)]] void k(device T* x [[buffer(0)]]) { x[0] = T(1); }
template [[host_name("z")]] kernel void k<int, 0>(device int*);
