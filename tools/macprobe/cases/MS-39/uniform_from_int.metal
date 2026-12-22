// MS-39: uniform<int> from a value read from memory //! grid 1; buffer 0 float 8 0; buffer 1 int 8 5 6 7 8
kernel void k(device float *o [[buffer(0)]], const device int *iv [[buffer(1)]], uint g [[thread_position_in_grid]]) { int z = iv[g]; uniform<int> b = z; o[g] = b; }
