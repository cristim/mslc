// EXPECT: valid
// DISASM: OpEntryPoint GLCompute
[[kernel, maybe_unused]] void k(device int* d [[buffer(0)]]) { d[0] = 1; }
[[maybe_unused]] [[vertex]] float4 v() { return float4(0); }
