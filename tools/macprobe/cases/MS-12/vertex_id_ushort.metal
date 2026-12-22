// MS-12 request: ushort as vertex_id
vertex float4 v(ushort i [[vertex_id]]) { return float4(float4(i).x, 0, 0, 1); }
