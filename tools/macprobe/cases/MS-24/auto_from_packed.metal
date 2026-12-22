// MS-24: generic lambda, auto from packed //! grid 1; buffer 0 uint 4 0; buffer 1 float 4 1
kernel void k(device uint *o [[buffer(0)]], device packed_float3 *p [[buffer(1)]]) { auto f = [](auto x) { return uint(sizeof(x)); }; o[0] = f(p[0]); }
