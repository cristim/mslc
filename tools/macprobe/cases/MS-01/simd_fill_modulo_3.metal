// MS-01 request: simd fill modulo 3 //! grid 32; buffer 0 uint 32; buffer 1 float 32 nan inf -inf 1e30 -1e30 -1 -1.5 2147483648 4294967296 300 -300 70000 1.5 2.5 0 -0
kernel void k(device uint*o [[buffer(0)]], const device float*a [[buffer(1)]], uint g [[thread_position_in_grid]]) { o[g]=as_type<uint>(simd_shuffle_and_fill_up(a[g],a[g],ushort(1),ushort(3))); }
