// MS-19: unbound device buffer //! grid 1; buffer 0 uint 4
kernel void k(device uint *o [[buffer(0)]], device uint *d [[buffer(3)]]) { o[0] = d == nullptr ? 1 : 2; o[1] = (d + 1) ? 1 : 2; }
