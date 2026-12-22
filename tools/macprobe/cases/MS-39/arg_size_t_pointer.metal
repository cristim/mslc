// MS-39: device size_t * as an argument //! grid 1; buffer 0 float 8 0; buffer 1 int 8 5 6 7 8
kernel void k(device float *o [[buffer(0)]], device size_t *n [[buffer(1)]]) { o[0] = n[0]; }
