// MS-25: coherent, identifier //! std 3.2
struct S { int coherent; }; kernel void k(device int *a [[buffer(0)]]) { int coherent = 1; S s; s.coherent = coherent; a[0] = s.coherent; }
