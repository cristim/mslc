// MS-12 request: float as vertex_id
vertex float4 v(float i [[vertex_id]]) { return float4(float4(i).x, 0, 0, 1); }
