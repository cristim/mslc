// EXPECT: error only a cast drops coherent
// Apple finds no matching function for a coherent pointer and a plain parameter.
void f(device uint *p) { p[0] = 1; }
kernel void k(coherent device uint *a [[buffer(0)]]) {
    f(a);
}
