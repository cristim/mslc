// MS-18: auto &e in a range for //! grid 4; buffer 0 uint 4; buffer 1 uint 8 1 2 3 4 5 6 7 8
kernel void k(device uint *o [[buffer(0)]], device uint *d [[buffer(1)]], uint g [[thread_position_in_grid]]) { array<uint, 4> a = { 1u, 2u, 3u, 4u }; for (auto &e : a) { e += 1; } o[g] = a[g]; }
