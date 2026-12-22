// MS-08 request: memory orders
kernel void k(device atomic_uint *u [[buffer(0)]], device uint *o [[buffer(1)]], device atomic_bool *ab [[buffer(2)]]) { atomic_fetch_add_explicit(u, 1u, memory_order_acq_rel); }
