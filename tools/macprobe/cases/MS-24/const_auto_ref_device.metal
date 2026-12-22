// MS-24: generic lambda, const auto ref device //! grid 1; buffer 0 uint 4 0
kernel void k(device uint *o [[buffer(0)]]) { o[1] = 4; auto f = [](const auto &x) { return x + 1; }; o[0] = f(o[1]); }
