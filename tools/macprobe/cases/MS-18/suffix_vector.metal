// MS-18: constant uint4 d[] //! grid 4; buffer 0 uint 4; buffer 1 uint 8 1 2 3 4 5 6 7 8
kernel void k(device uint *o [[buffer(0)]], constant uint4 d[] [[buffer(1)]], uint g [[thread_position_in_grid]]) { o[g] = d[g / 2][g]; }
