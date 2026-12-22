// MS-18: uint &r as a helper parameter //! grid 4; buffer 0 uint 4; buffer 1 uint 8 1 2 3 4 5 6 7 8
void h(uint &r) { r = 9; } kernel void k(device uint *o [[buffer(0)]], device uint *d [[buffer(1)]], uint g [[thread_position_in_grid]]) { uint x = g; h(x); o[g] = x; }
