// MS-08 request: atomic_bool size and alignment //! grid 1; buffer 1 uint 3
struct S { char c; atomic_bool b; char d; }; kernel void k(device atomic_uint *u [[buffer(0)]], device uint *o [[buffer(1)]], device atomic_bool *ab [[buffer(2)]]) { o[0] = sizeof(atomic_bool); o[1] = alignof(atomic_bool); o[2] = sizeof(S); }
