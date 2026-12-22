// MS-16: lambdas //! grid 1; buffer 0 uint 4
template <typename F> uint call(F f) { return f(3u); } kernel void k(device uint *o [[buffer(0)]]) { uint a = 5, b = 1; auto r = [&](uint x) { b += x; return a; }; auto v = [=](uint x) mutable { a += x; return a; }; o[0] = r(2); o[1] = b; o[2] = v(1) + v(1); o[3] = call([a](uint x) { return a * x; }); }
