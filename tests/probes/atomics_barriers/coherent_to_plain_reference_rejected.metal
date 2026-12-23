// EXPECT: error only a cast drops coherent
// A plain reference cannot bind coherent memory.
kernel void k(coherent device uint *a [[buffer(0)]]) {
    device uint &r = a[1];
    r = 1;
}
