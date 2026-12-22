// MS-11 request: host name equal to a called function //! names h
uint h(uint x) { return x; } [[host_name("h")]] kernel void a(device uint *o [[buffer(0)]]) { o[0] = h(1); }
