// MS-11 request: which value does "a" write //! names a b; grid 1; entry a; buffer 0 uint 1
[[host_name("b")]] kernel void a(device uint *o [[buffer(0)]]) { o[0] = 1; } [[host_name("a")]] kernel void b(device uint *o [[buffer(0)]]) { o[0] = 2; }
