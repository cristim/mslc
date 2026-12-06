// EXPECT: valid
// DISASM: OpEntryPoint GLCompute
[[visible]] float vis(device int* d, int i) { return float(d[i]); }
[[stitchable]] float st(device int* d, int i) { return float(d[i]); }
kernel void k(device int* d [[buffer(0)]], device float* o [[buffer(1)]]) { o[0] = vis(d, 0) + st(d, 1); }
