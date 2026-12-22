// MS-25: coherent, identifier 31 //! std 3.1
kernel void k(device int *a [[buffer(0)]]) { int coherent = 1; a[0] = coherent; }
