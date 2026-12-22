// MS-28: pixel == pixel and != for snorm -128 against -127 (two bit patterns of -1) //! grid 1; buffer 0 uint 2 128 129; buffer 1 uint 2 0
kernel void k(device const rgba8snorm<half4> *p [[buffer(0)]], device uint *o [[buffer(1)]]) { o[0] = p[0] == p[1]; o[1] = p[0] != p[1]; }
