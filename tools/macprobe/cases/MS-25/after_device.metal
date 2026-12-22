// MS-25: coherent, after device //! std 3.2
kernel void k(device coherent uint *a [[buffer(0)]]) { a[0] = 1; }
