// MS-09 request: encoder for a pointer without id //! grid 1; buffer 1 uint 64; encoder 0 ptr:0
struct S { device float* p; }; kernel void k(constant S &s [[buffer(0)]], device uint *o [[buffer(1)]]) { o[0] = sizeof(S); o[1] = alignof(S); o[2] = __builtin_offsetof(S, p); if (o[63] == 1u) o[62] = uint(s.p[0]); }
