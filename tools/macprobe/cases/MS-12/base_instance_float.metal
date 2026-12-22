// MS-12 request: float as base_instance
vertex float4 v(float i [[base_instance]]) { return float4(float4(i).x, 0, 0, 1); }
