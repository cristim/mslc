// MS-39: row 4 of a float4x4 column //! grid 1; buffer 0 float 8 0; buffer 1 int 8 5 6 7 8
kernel void k(device float *o [[buffer(0)]], const device int *iv [[buffer(1)]], uint g [[thread_position_in_grid]]) { float4x4 m(1); o[g] = m[0][4]; }
