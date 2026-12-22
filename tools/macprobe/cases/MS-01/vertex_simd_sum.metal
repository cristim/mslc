// MS-01 request: simd_sum in a vertex function
vertex float4 v(uint i [[vertex_id]]){return float4(simd_sum(float(i)));}
