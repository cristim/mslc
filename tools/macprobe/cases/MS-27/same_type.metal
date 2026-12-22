// MS-27: coherent, same type //! std 3.2; grid 1; buffer 0 uint 4 0
kernel void k(coherent device uint *a [[buffer(0)]]) { a[0] = is_same_v<decltype(a), device uint *> ? 1 : 2; }
