// MS-18: atomic_bool as a return type
atomic_bool f(int i) { return i; } kernel void k(device uint *o [[buffer(0)]]) { f(1); o[0] = 1; }
