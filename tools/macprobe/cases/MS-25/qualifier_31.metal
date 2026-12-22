// MS-25: coherent, qualifier 31 //! std 3.1
kernel void k(coherent device uint *a [[buffer(0)]]) { a[0] = 1; }
