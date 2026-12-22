// MS-28: a pixel type as a constant reference entry parameter and a member of a vertex output //! grid 1; buffer 0 uint 1 0
struct V { float4 p [[position]]; rgba8unorm<half4> c; };
vertex V v(uint i [[vertex_id]]) { V o; o.p = float4(0); o.c = half4(1); return o; }
kernel void k(device uint *o [[buffer(0)]]) { o[0] = 1; }
