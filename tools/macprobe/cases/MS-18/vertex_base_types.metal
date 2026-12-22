// MS-18: ushort vertex_id with uint base_vertex
vertex float4 v(ushort i [[vertex_id]], uint b [[base_vertex]]) { return float4(i + b); }
