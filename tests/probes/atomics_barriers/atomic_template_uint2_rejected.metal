// EXPECT: error atomic<T> is lowered for
kernel void k(device atomic<uint2> *a [[buffer(0)]]) {}
