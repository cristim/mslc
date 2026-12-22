// MS-25: coherent, argument threadgroup //! std 3.2
kernel void k(coherent(threadgroup) device uint *a [[buffer(0)]]) { a[0] = 1; }
