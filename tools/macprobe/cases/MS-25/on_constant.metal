// MS-25: coherent, on constant //! std 3.2
kernel void k(device uint *a [[buffer(0)]], coherent constant uint *t [[buffer(1)]]) { a[0] = t[0]; }
