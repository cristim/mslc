// EXPECT: error atomic<T> is lowered for
kernel void k(device atomic<ulong> *a [[buffer(0)]]) {}
