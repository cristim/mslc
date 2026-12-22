// MS-25: coherent, cast to //! std 3.2
kernel void k(device uint *a [[buffer(0)]]) { coherent device uint *p = (coherent device uint *)a; p[0] = 1; }
