// MS-24: generic lambda, device auto ref //! grid 1; buffer 0 uint 4 0
kernel void k(device uint *o [[buffer(0)]]) { o[1] = 4; auto f = [](device auto &x) { x += 1; return x; }; o[0] = f(o[1]); }
