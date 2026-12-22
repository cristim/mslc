// MS-18: atomic_bool by value
uint f(atomic_bool a) { return 1; } kernel void k(device uint *o [[buffer(0)]], device atomic_bool *b [[buffer(1)]]) { o[0] = f(b[0]); }
