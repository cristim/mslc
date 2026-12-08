// EXPECT: error atomic<T> is lowered for
kernel void k(device atomic<bool> *a [[buffer(0)]]) {}
