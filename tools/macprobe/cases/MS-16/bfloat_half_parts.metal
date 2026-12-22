// MS-16: bfloat3 of three halves
kernel void k(device ushort *o [[buffer(0)]], constant half &h [[buffer(1)]]) { bfloat3 v = bfloat3(h, h, h); o[0] = as_type<ushort>(v.x); }
