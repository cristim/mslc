// MS-18: two plain kernels, one name, one signature in two host names //! names a
[[host_name("a")]] kernel void k(device uint *o [[buffer(0)]]) { o[0] = 1; } [[host_name("a")]] kernel void j(device uint *o [[buffer(0)]]) { o[0] = 2; }
