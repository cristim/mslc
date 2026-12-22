// MS-25: coherent, overloads //! std 3.2
uint f(device uint *p) { return 1; } uint f(coherent device uint *p) { return 2; } kernel void k(coherent device uint *a [[buffer(0)]]) { a[0] = f(a); }
