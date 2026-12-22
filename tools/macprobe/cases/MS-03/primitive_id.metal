// MS-03 request: vertex output struct holding primitive_id //! std 3.1
struct V { float4 pos [[position]]; float c; uint id [[primitive_id]]; }; vertex V v(uint i [[vertex_id]]) { V o; o.pos = float4(i); o.c = 1; return o; } fragment float4 f(V in [[stage_in]]) { return in.id ? float4(in.c) : float4(0); }
