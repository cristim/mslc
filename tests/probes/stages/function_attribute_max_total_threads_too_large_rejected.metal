// EXPECT: error needs a constant integer argument (a long is not an index
[[max_total_threads_per_threadgroup(4294967296)]] kernel void k(device int* d [[buffer(0)]]) { d[0] = 1; }
