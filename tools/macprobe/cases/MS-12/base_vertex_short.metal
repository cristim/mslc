// MS-12 request: short as base_vertex
vertex float4 v(short i [[base_vertex]]) { return float4(float4(i).x, 0, 0, 1); }
