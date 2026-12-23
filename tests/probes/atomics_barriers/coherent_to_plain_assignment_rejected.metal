// EXPECT: error only a cast drops coherent
// Assigning a coherent pointer to a plain pointer local drops coherent.
kernel void k(coherent device uint *a [[buffer(0)]], device uint *b [[buffer(1)]]) {
    device uint *p = b;
    p = a + 1;
    p[0] = 1;
}
