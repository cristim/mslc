// MS-12 request: float as base_vertex
vertex float4 v(float i [[base_vertex]]) { return float4(float4(i).x, 0, 0, 1); }
