// MS-24: generic lambda, thread auto ref //! grid 1; buffer 0 uint 4 0
kernel void k(device uint *o [[buffer(0)]]) { uint a = 1; auto f = [](thread auto &x) { x += 1; }; f(a); o[0] = a; }
