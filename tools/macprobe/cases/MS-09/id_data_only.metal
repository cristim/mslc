// MS-09 request: encoder for float4 with id //! grid 1; buffer 1 uint 64; encoder 0 data:0
struct S { float4 k [[id(0)]]; }; kernel void k(constant S &s [[buffer(0)]], device uint *o [[buffer(1)]]) { o[0] = sizeof(S); o[1] = alignof(S); o[2] = __builtin_offsetof(S, k); if (o[63] == 1u) o[62] = uint(s.k.x); }
