// MS-01 request: load with memory_order_release //! grid 32; buffer 0 uint 1; buffer 1 uint 1
kernel void k(device atomic_uint*p [[buffer(0)]], device uint*o [[buffer(1)]]) { o[0]=atomic_load_explicit(p,memory_order_release); }
