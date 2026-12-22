// MS-25: coherent, plain to coherent parameter //! std 3.2
void f(coherent device uint *p) { p[0] = 1; } kernel void k(device uint *a [[buffer(0)]]) { f(a); }
