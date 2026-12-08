// EXPECT: error needs a constant integer argument
[[max_total_threads_per_threadgroup(1.5)]] kernel void k(device int* d [[buffer(0)]]) { d[0] = 1; }
