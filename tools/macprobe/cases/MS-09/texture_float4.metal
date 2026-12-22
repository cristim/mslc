// MS-09 request: layout of texture, float4 //! grid 1; buffer 1 uint 64; encoder 0 tex:0 data:1
struct S { texture2d<float> a; float4 k; }; kernel void k(constant S &s [[buffer(0)]], device uint *o [[buffer(1)]]) { o[0] = sizeof(S); o[1] = alignof(S); o[2] = __builtin_offsetof(S, a); o[3] = __builtin_offsetof(S, k); if (o[63] == 1u) o[62] = uint(s.a.get_width() + uint(s.k.x)); }
