// MS-12 request: int as instance_id
vertex float4 v(int i [[instance_id]]) { return float4(float4(i).x, 0, 0, 1); }
