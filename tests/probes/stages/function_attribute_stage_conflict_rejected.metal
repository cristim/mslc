// EXPECT: error attributes are not compatible
[[kernel, vertex]] void k(device int* d [[buffer(0)]]) { d[0] = 1; }
