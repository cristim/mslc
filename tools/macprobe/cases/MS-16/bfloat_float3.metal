// MS-16: bfloat3 of a float3 //! grid 1; buffer 0 ushort 1; buffer 1 float 4 1.5
kernel void k(device ushort *o [[buffer(0)]], constant float3 &f [[buffer(1)]]) { bfloat3 v = bfloat3(f); o[0] = as_type<ushort>(v.x); }
