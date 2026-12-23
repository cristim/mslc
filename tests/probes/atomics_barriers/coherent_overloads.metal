// EXPECT: valid
// MSL 3.2 spec 4.8: overloads that differ only in coherent are two functions; a plain argument takes the plain
// one and a coherent argument the coherent one. The other choice would not compile (a float under "&").
uint f(device uint *p) { return p[0]; }
float f(coherent device uint *p) { return 1.0; }
float g(device int *p) { return 1.0; }
int g(coherent device int *p) { return p[0]; }
kernel void k(coherent device int *a [[buffer(0)]], device uint *b [[buffer(1)]]) {
    b[1] = b[2] & f(b);
    a[1] = a[2] & g(a);
}
