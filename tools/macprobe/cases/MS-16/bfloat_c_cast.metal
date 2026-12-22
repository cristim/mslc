// MS-16: C cast of a float to bfloat3
kernel void k(device ushort *o [[buffer(0)]], constant float &f [[buffer(1)]]) { bfloat3 v = (bfloat3)f; o[0] = as_type<ushort>(v.x); }
