// MS-18: atomic_bool(5)
kernel void k(device uint *o [[buffer(0)]]) { atomic_bool a = atomic_bool(5); o[0] = 1; }
