// MS-05 request: interpolation qualifier on a position parameter //! std 3.1
fragment float4 a(float4 p [[position, center_no_perspective]]) { return p; }
