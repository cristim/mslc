// EXPECT: error cannot appear more than once
[[max_total_threads_per_threadgroup(8)]] [[max_total_threads_per_threadgroup(8)]] kernel void k(device int* d [[buffer(0)]]) { d[0] = 1; }
