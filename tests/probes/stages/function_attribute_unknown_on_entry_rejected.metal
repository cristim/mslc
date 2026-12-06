// EXPECT: error is not lowered on an entry point
[[kernel, visible]] void k(device int* d [[buffer(0)]]) { d[0] = 1; }
