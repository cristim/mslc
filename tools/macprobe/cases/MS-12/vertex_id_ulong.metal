// MS-12 request: ulong as vertex_id
vertex float4 v(ulong i [[vertex_id]]) { return float4(float4(i).x, 0, 0, 1); }
