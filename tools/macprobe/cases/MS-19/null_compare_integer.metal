// MS-19: pointer against 1
kernel void k(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]]) { o[0] = c == 1; }
