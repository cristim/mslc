// MS-39: quad_shuffle_and_fill_up with modulo 3 //! grid 1; buffer 0 float 8 0; buffer 1 int 8 5 6 7 8
kernel void k(device float *o [[buffer(0)]], const device int *iv [[buffer(1)]], uint g [[thread_position_in_grid]]) { o[g] = quad_shuffle_and_fill_up(float(g), 1.0f, ushort(1), ushort(3)); }
