// MS-18: threadgroup atomic_bool kernel argument
kernel void k(device uint *o [[buffer(0)]], threadgroup atomic_bool *b [[threadgroup(0)]]) { atomic_store_explicit(b, true, memory_order_relaxed); o[0] = atomic_load_explicit(b, memory_order_relaxed); }
