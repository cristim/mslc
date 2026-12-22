// MS-16: overload, one without host_name //! names k k2
kernel void k(device uint *o [[buffer(0)]]) { o[0] = 1; } [[host_name("k2")]] kernel void k(device float *o [[buffer(0)]]) { o[0] = 2; }
