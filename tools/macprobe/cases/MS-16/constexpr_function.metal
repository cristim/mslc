// MS-16: constexpr function sizes an array //! grid 1; buffer 0 uint 2
constexpr uint sq(uint n) { uint r = 0; for (uint i = 0; i < n; i++) r += n; return r; } kernel void k(device uint *o [[buffer(0)]]) { uint a[sq(3)]; a[8] = 4; o[0] = sizeof(a); o[1] = a[8]; }
