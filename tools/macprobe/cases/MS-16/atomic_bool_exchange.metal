// MS-16: atomic_bool exchange //! grid 4; buffer 0 uint 4 0 1 2 256; buffer 1 uint 4
kernel void k(device atomic_bool *a [[buffer(0)]], device uint *o [[buffer(1)]], uint g [[thread_position_in_grid]]) { o[g] = atomic_exchange_explicit(&a[g], true, memory_order_relaxed); }
