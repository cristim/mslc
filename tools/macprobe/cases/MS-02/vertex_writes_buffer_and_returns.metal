// MS-02 request: vertex function writing a buffer with non-void return //! std 3.1
vertex float4 v(device float *o [[buffer(0)]], uint i [[vertex_id]]){o[i]=1; return float4(1);}
