// MS-18: vertex and fragment of one name //! names main0
vertex float4 main0(uint i [[vertex_id]]) { return float4(i); } fragment float4 main0(float4 p [[position]]) { return p; }
