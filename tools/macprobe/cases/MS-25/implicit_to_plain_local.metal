// MS-25: coherent, implicit to plain local //! std 3.2
kernel void k(coherent device uint *a [[buffer(0)]]) { device uint *p = a; p[0] = 1; }
