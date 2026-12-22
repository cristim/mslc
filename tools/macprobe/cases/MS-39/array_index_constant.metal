// MS-39: element 4 of an array of 4 //! grid 1; buffer 0 float 8 0; buffer 1 int 8 5 6 7 8
kernel void k(device float *o [[buffer(0)]], const device int *iv [[buffer(1)]], uint g [[thread_position_in_grid]]) { float v[4] = {1, 2, 3, 4}; o[g] = v[4] * 0.0f; }
