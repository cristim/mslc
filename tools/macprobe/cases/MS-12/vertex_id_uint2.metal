// MS-12 request: uint2 as vertex_id
vertex float4 v(uint2 i [[vertex_id]]) { return float4(float4(i).x, 0, 0, 1); }
