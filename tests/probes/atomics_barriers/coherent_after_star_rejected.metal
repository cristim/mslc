// EXPECT: error may not be qualified with coherent
// Apple refuses coherent written after the "*".
kernel void k(device uint * coherent a [[buffer(0)]]) {
    a[0] = 1;
}
