// EXPECT: error invalid value for 'max_total_threads_per_threadgroup'
[[max_total_threads_per_threadgroup(0)]] kernel void k(device int* d [[buffer(0)]]) { d[0] = 1; }
