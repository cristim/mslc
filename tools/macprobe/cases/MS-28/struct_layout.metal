// MS-28: size and member offsets of a struct of mixed pixel types, and of an array stride //! grid 1; buffer 0 uint 4 0
struct S { r8unorm<half> a; rgb10a2<half4> b; rg8snorm<float2> c; rgba16unorm<float4> d; };
kernel void k(device uint *o [[buffer(0)]], device S *s [[buffer(1)]]) { o[0] = sizeof(S); o[1] = alignof(S); o[2] = sizeof(rg8unorm<half2>[3]); }
