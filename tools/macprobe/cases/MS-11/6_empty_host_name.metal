// MS-11 request: empty host_name
[[host_name("")]] kernel void a(device uint *o [[buffer(0)]]) { o[0] = 1; }
