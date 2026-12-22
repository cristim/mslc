// MS-08 request: threadgroup atomic_float
kernel void k(device atomic_uint *u [[buffer(0)]], device uint *o [[buffer(1)]], device atomic_bool *ab [[buffer(2)]], threadgroup atomic_float *tf [[threadgroup(0)]]) { atomic_fetch_add_explicit(tf, 1.0f, memory_order_relaxed); }
