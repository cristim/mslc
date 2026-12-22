// MS-16: vertex_id of type int on a helper parameter
float4 h(int i [[vertex_id]]) { return float4(i); } vertex float4 v(uint i [[vertex_id]]) { return h(i); }
