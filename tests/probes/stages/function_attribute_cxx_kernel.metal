// EXPECT: valid
// DISASM: OpEntryPoint GLCompute
// DISASM: OpStore
[[kernel]] void k(device int* d [[buffer(0)]]) { d[0] = 1; }
