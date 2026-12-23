// EXPECT: error only a cast drops coherent
// Apple refuses the implicit conversion of a coherent pointer to a plain one.
kernel void k(coherent device uint *a [[buffer(0)]]) {
    device uint *p = a;
    p[0] = 1;
}
