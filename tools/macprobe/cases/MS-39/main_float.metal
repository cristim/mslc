// MS-39: a function named main that returns float //! grid 1; buffer 0 float 8 0; buffer 1 int 8 5 6 7 8
float main(float x) { return x; } kernel void k(device float *o [[buffer(0)]], const device int *iv [[buffer(1)]], uint g [[thread_position_in_grid]]) { o[g] = main(2.0f); }
