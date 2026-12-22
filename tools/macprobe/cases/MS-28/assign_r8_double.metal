// MS-28: does pixel<half> = a float literal compile //! grid 1; buffer 0 uint 1 0
kernel void k(device r8unorm<half> *p [[buffer(0)]]) { p[0] = 0.5; }
