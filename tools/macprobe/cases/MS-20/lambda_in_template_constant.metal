// MS-20: lambda in template constant //! grid 1; buffer 0 uint 4 0
template <int N> uint add(uint x) { auto f = [=](uint y) { return x * y + N; }; return f(10); }
kernel void k(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) { o[0] = add<1>(2); o[1] = add<7>(3); }
