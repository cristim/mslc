// MS-09 request: encoder for a plain data struct //! grid 1; buffer 1 uint 64; encoder 0 data:0 data:1
struct S { float4 a; int b; }; kernel void k(constant S &s [[buffer(0)]], device uint *o [[buffer(1)]]) { o[0] = sizeof(S); o[1] = alignof(S); o[2] = __builtin_offsetof(S, a); o[3] = __builtin_offsetof(S, b); if (o[63] == 1u) o[62] = uint(s.a.x + s.b); }
