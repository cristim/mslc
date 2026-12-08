// EXPECT: valid
// DISASM: OpEntryPoint GLCompute
[[max_total_threads_per_threadgroup(64), kernel]] [[kernel]] void k(device int* d [[buffer(0)]]) { d[0] = 1; }
