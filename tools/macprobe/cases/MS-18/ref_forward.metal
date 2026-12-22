// MS-18: auto &&r of a thread variable //! grid 4; buffer 0 uint 4; buffer 1 uint 8 1 2 3 4 5 6 7 8
kernel void k(device uint *o [[buffer(0)]], device uint *d [[buffer(1)]], uint g [[thread_position_in_grid]]) { uint x = g; auto &&r = x; r = 9; o[g] = x; }
