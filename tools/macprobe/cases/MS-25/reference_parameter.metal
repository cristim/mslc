// MS-25: coherent, reference parameter //! std 3.2
kernel void k(coherent device uint &a [[buffer(0)]]) { a = 1; }
