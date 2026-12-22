// MS-28: loads from a constant buffer of pixels and of a struct with a pixel member //! grid 1; buffer 0 uint 4 0; buffer 1 uint 1 4278222848; buffer 2 uint 1 255
struct S { rgba8unorm<half4> a; };
kernel void k(device float4 *o [[buffer(0)]], constant rgba8unorm<half4> *c [[buffer(1)]], constant S &s [[buffer(2)]]) { o[0] = float4(half4(c[0]) + half4(0)); half4 v = s.a; o[0] += float4(v); }
