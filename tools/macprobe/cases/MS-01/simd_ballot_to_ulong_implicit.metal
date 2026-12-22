// MS-01 request: simd ballot to ulong implicit //! grid 32; buffer 0 uint 32; buffer 1 float 32 nan inf -inf 1e30 -1e30 -1 -1.5 2147483648 4294967296 300 -300 70000 1.5 2.5 0 -0
kernel void k(device uint*o [[buffer(0)]], const device float*a [[buffer(1)]], uint g [[thread_position_in_grid]]) { ulong m=simd_ballot(true); o[g]=uint(m); }
