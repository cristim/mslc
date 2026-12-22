// MS-20: generic lambda mixed parameters //! grid 1; buffer 0 uint 4 0
kernel void k(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) { uint n = 5; auto f = [&](auto x, uint y) { n += y; return x * y; }; o[0] = f(2u, 3u); o[1] = uint(f(1.5f, 4u)); o[2] = n; }
