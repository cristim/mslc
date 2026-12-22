// MS-19: nullptr and two pointer overloads
uint h(constant uint *p) { return 1; } uint h(device uint *p) { return 2; } kernel void k(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]]) { o[0] = h(nullptr); }
