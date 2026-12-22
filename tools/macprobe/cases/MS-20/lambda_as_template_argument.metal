// MS-20: lambda as template argument //! grid 1; buffer 0 uint 4 0
template <typename F> uint apply(F f, uint x) { return f(x) + f(x + 1); }
kernel void k(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) { uint c = 3; o[0] = apply([=](uint v) { return v * c; }, 2); o[1] = apply([](uint v) { return v; }, 5); }
