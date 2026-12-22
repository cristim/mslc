// MS-15 request: kernel a, bfloat3 construction //! grid 1; buffer 0 ushort 1; buffer 1 float 1 1.5
kernel void a(device ushort* o [[buffer(0)]], constant float& f [[buffer(1)]]) { bfloat3 v = bfloat3(f); o[0] = as_type<ushort>(v.x); }
