// MS-16: same parameter types, different host names
[[host_name("a")]] kernel void k(device uint *o [[buffer(0)]]) { o[0] = 1; } [[host_name("b")]] kernel void k(device uint *o [[buffer(0)]]) { o[0] = 2; }
