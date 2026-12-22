// MS-09 request: layout of float4, texture //! grid 1; buffer 1 uint 64; encoder 0 data:0 tex:1
struct S { float4 k; texture2d<float> a; }; kernel void k(constant S &s [[buffer(0)]], device uint *o [[buffer(1)]]) { o[0] = sizeof(S); o[1] = alignof(S); o[2] = __builtin_offsetof(S, k); o[3] = __builtin_offsetof(S, a); if (o[63] == 1u) o[62] = uint(s.a.get_width() + uint(s.k.x)); }
