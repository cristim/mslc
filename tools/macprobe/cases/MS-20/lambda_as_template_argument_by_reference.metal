// MS-20: lambda as template argument by reference //! grid 1; buffer 0 uint 4 0
template <typename F> uint apply(thread const F &f, uint x) { return f(x); }
kernel void k(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) { uint c = 3; auto f = [&c](uint v) { c++; return v * c; }; o[0] = apply(f, 2); o[1] = c; }
