// MS-18: const auto &r of a temporary //! grid 4; buffer 0 uint 4; buffer 1 uint 8 1 2 3 4 5 6 7 8
kernel void k(device uint *o [[buffer(0)]], device uint *d [[buffer(1)]], uint g [[thread_position_in_grid]]) { const auto &r = g + 1; o[g] = r; }
