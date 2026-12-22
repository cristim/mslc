// MS-19: unbound constant reference //! grid 1; buffer 0 uint 4
kernel void k(device uint *o [[buffer(0)]], constant uint &c [[buffer(1)]]) { o[0] = &c ? 1 : 2; }
