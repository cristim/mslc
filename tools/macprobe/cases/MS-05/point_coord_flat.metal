// MS-05 request: flat on point_coord //! std 3.1
fragment float4 b(float2 p [[point_coord, flat]]) { return p.xyxy; }
