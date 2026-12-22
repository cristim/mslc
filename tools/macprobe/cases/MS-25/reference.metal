// MS-25: coherent, reference //! std 3.2
kernel void k(coherent device uint *a [[buffer(0)]]) { coherent device uint &r = a[1]; r = 1; }
