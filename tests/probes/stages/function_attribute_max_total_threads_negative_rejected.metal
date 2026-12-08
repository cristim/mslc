// EXPECT: error needs a constant integer argument between 0 and 4294967295, found -1
[[max_total_threads_per_threadgroup(-1)]] kernel void k(device int* d [[buffer(0)]]) { d[0] = 1; }
