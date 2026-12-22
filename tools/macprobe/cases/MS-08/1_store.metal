// MS-08 request: atomic_bool store layout //! grid 1; buffer 2 uchar 8
struct S { char c; atomic_bool b; char d; }; kernel void k(device atomic_uint *u [[buffer(0)]], device uint *o [[buffer(1)]], device atomic_bool *ab [[buffer(2)]]) { atomic_store_explicit(&ab[1], true, memory_order_relaxed); }
