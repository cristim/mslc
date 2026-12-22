// MS-20: lambda in template //! grid 1; buffer 0 uint 4 0
template <typename T> T twice(T x) { auto f = [&](T y) { return x + y; }; return f(x); }
kernel void k(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) { o[0] = twice(2u); o[1] = uint(twice(1.5f)); }
