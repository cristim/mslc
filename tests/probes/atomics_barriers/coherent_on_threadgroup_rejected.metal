// EXPECT: error other than device may not be coherent-qualified
// Apple refuses coherent on a pointer to any address space but device.
kernel void k(coherent threadgroup uint *t [[threadgroup(0)]]) {
    t[0] = 1;
}
