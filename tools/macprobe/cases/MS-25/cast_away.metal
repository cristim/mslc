// MS-25: coherent, cast away //! std 3.2
kernel void k(coherent device uint *a [[buffer(0)]]) { device uint *p = (device uint *)a; p[0] = 1; }
