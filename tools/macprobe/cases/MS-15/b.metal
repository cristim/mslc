// MS-15 request: kernel b, bfloat3 construction //! grid 1; buffer 0 ushort 1; buffer 1 int 1 3
kernel void b(device ushort* o [[buffer(0)]], constant int& f [[buffer(1)]]) { bfloat3 v = bfloat3(f); o[0] = as_type<ushort>(v.x); }
