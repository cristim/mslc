// MS-18: copy a struct with atomic_bool //! grid 4; buffer 0 uint 4; buffer 1 uint 8 1 2 3 4 5 6 7 8
struct S { atomic_bool b; uint n; }; kernel void k(device S *p [[buffer(1)]], device uint *o [[buffer(0)]]) { p[1] = p[0]; o[0] = p[1].n; }
