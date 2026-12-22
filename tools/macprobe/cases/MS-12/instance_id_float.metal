// MS-12 request: float as instance_id
vertex float4 v(float i [[instance_id]]) { return float4(float4(i).x, 0, 0, 1); }
