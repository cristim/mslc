// MS-20: generic lambda //! grid 1; buffer 0 uint 4 0
kernel void k(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) { auto f = [](auto x) { return x + x; }; o[0] = f(2u); o[1] = uint(f(1.5f)); o[2] = sizeof(f(ushort(1))); }
