// MS-27: coherent, overloads plain argument //! std 3.2; grid 1; buffer 0 uint 4 0
uint f(device uint *p) { return 1; } uint f(coherent device uint *p) { return 2; } kernel void k(device uint *a [[buffer(0)]]) { a[0] = f(a); }
