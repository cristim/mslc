// MS-18: two plain kernels of one name //! names k
kernel void k(device uint *o [[buffer(0)]]) { o[0] = 1; } kernel void k(device float *o [[buffer(0)]]) { o[0] = 2; }
