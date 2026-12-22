// MS-16: overload across stages //! names a b
[[host_name("a")]] kernel void k(device uint *o [[buffer(0)]]) { o[0] = 1; } [[host_name("b")]] vertex float4 k(uint i [[vertex_id]]) { return float4(i); }
