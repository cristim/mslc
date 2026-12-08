// EXPECT: error attribute takes no arguments
[[kernel(1)]] void k(device int* d [[buffer(0)]]) { d[0] = 1; }
