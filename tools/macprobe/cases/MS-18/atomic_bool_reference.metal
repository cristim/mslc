// MS-18: device atomic_bool& kernel parameter //! grid 4; buffer 0 uint 4; buffer 1 uint 8 1 2 3 4 5 6 7 8
kernel void k(device uint *o [[buffer(0)]], device atomic_bool &b [[buffer(1)]]) { o[0] = atomic_load_explicit(&b, memory_order_relaxed); }
