// MS-25: coherent, on threadgroup //! std 3.2
kernel void k(device uint *a [[buffer(0)]], coherent threadgroup uint *t [[threadgroup(0)]]) { t[0] = 1; a[0] = t[0]; }
