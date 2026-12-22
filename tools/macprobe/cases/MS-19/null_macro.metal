// MS-19: NULL and 0 //! grid 1; buffer 0 uint 4; buffer 1 uint 4 5
kernel void k(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]]) { constant uint *p = NULL; constant uint *q = 0; o[0] = p == q; o[1] = c != NULL; o[2] = c != 0; }
