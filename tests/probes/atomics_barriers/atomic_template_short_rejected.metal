// EXPECT: error atomic<T> is lowered for
kernel void k(device atomic<short> *a [[buffer(0)]]) {}
