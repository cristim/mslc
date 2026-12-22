// MS-25: coherent, after type //! std 3.2
kernel void k(device uint coherent *a [[buffer(0)]]) { a[0] = 1; }
