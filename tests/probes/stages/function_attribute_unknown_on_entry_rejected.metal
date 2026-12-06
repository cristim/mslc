// EXPECT: error is not lowered
[[kernel, host_name("abc")]] void k(device int* d [[buffer(0)]]) { d[0] = 1; }
