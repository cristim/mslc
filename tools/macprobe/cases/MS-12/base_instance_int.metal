// MS-12 request: int as base_instance
vertex float4 v(int i [[base_instance]]) { return float4(float4(i).x, 0, 0, 1); }
