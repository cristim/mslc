// MS-11 request: overloaded kernels with host names //! names k k1 k2
[[host_name("k1")]] kernel void k(device uint *o [[buffer(0)]]) { o[0] = 1; } [[host_name("k2")]] kernel void k(device float *o [[buffer(0)]]) { o[0] = 1; }
