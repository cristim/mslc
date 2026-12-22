// MS-16: packed_vec<bool, 3> layout //! grid 1; buffer 0 uint 2
kernel void k(device uint *o [[buffer(0)]]) { o[0] = sizeof(packed_vec<bool, 3>); o[1] = alignof(packed_vec<bool, 3>); }
