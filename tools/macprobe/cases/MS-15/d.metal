// MS-15 request: kernel d, bfloat3 construction //! grid 1; buffer 0 ushort 1; buffer 1 float 2 1.5 2.5
kernel void d(device ushort* o [[buffer(0)]], constant float2& f [[buffer(1)]]) { bfloat3 v = bfloat3(bfloat2(f), bfloat(f.x)); o[0] = as_type<ushort>(v.x); }
