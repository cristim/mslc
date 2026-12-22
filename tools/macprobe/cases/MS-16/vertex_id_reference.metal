// MS-16: vertex_id by reference
vertex float4 v(thread uint &i [[vertex_id]]) { return float4(i); }
