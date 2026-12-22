// MS-39: quad_sum in a vertex function //! grid 1; buffer 0 float 8 0; buffer 1 int 8 5 6 7 8
vertex float4 v(uint i [[vertex_id]]) { return float4(quad_sum(float(i))); }
