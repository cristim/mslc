// MS-15 request: kernel e, bfloat3 construction //! grid 1; buffer 0 ushort 1; buffer 1 float 1 1.5
kernel void e(device ushort* o [[buffer(0)]], constant float& f [[buffer(1)]]) { bfloat3 v = { f, f, f }; o[0] = as_type<ushort>(v.x); }
