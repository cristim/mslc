// MS-03 request: vertex output struct holding front_facing //! std 3.1
struct V { float4 pos [[position]]; float c; bool ff [[front_facing]]; }; vertex V v(uint i [[vertex_id]]) { V o; o.pos = float4(i); o.c = 1; return o; } fragment float4 f(V in [[stage_in]]) { return in.ff ? float4(in.c) : float4(0); }
