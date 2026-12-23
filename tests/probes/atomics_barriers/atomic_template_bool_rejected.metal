// EXPECT: error atomic_bool is lowered in threadgroup memory only
// atomic<bool> is atomic_bool, which has no device layout (MSL 2.6 states no size).
kernel void k(device atomic<bool> *a [[buffer(0)]]) {}
