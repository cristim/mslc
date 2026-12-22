// MS-19: an unknown attribute //! grid 1; buffer 0 uint 4
kernel void k(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]]) { [[foo]] uint x = 1; o[0] = x; }
