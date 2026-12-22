// MS-24: generic lambda, auto pack //! grid 1; buffer 0 uint 4 0
kernel void k(device uint *o [[buffer(0)]]) { auto f = [](auto... xs) { return (xs + ...); }; o[0] = f(1u, 2u, 3u); }
