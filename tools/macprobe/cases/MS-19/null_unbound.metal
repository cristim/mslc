// MS-19: tests of an unbound buffer //! grid 1; buffer 0 uint 4
kernel void k(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]]) { o[0] = c ? 1 : 2; o[1] = c != nullptr ? 1 : 2; o[2] = !c ? 1 : 2; bool b = c; o[3] = b ? 1 : 2; }
