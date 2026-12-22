// MS-18: host name equal to another kernel //! names j k
[[host_name("j")]] kernel void k(device uint *o [[buffer(0)]]) { o[0] = 1; } kernel void j(device uint *o [[buffer(0)]]) { o[0] = 2; }
