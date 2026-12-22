// MS-19: pointer to a bool parameter //! grid 1; buffer 0 uint 4; buffer 1 uint 4 5
uint h(bool b) { return b; } kernel void k(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]]) { o[0] = h(c); }
