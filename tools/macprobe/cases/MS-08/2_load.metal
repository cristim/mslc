// MS-08 request: threadgroup atomic_float
kernel void k(device atomic_uint *u [[buffer(0)]], device uint *o [[buffer(1)]], device atomic_bool *ab [[buffer(2)]], threadgroup atomic_float *tf [[threadgroup(0)]]) { o[0] = uint(atomic_load_explicit(tf, memory_order_relaxed)); }
