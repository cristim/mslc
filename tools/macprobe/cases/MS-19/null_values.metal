// MS-19: null pointer values //! grid 1; buffer 0 uint 4; buffer 1 uint 4 5
uint h(constant uint *p) { return p ? p[0] : 7; } kernel void k(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]]) { constant uint *p = nullptr; o[0] = h(p); p = c; o[1] = h(p); o[2] = h(nullptr); bool b; b = p; o[3] = b; }
