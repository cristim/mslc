// MS-20: generic lambda static local type //! grid 1; buffer 0 uint 4 0
kernel void k(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) { auto f = [](auto x) { decltype(x) y = x; return y / 2; }; o[0] = f(3u); o[1] = uint(f(3.0f) * 10.0f); }
