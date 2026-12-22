// MS-25: coherent, to plain parameter //! std 3.2
void f(device uint *p) { p[0] = 1; } kernel void k(coherent device uint *a [[buffer(0)]]) { f(a); }
