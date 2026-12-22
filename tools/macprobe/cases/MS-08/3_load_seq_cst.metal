// MS-08 request: memory orders
kernel void k(device atomic_uint *u [[buffer(0)]], device uint *o [[buffer(1)]], device atomic_bool *ab [[buffer(2)]]) { o[0] = atomic_load_explicit(u, memory_order_seq_cst); }
