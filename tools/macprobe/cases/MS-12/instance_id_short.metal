// MS-12 request: short as instance_id
vertex float4 v(short i [[instance_id]]) { return float4(float4(i).x, 0, 0, 1); }
