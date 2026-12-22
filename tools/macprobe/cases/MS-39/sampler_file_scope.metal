// MS-39: a file-scope constant sampler that is not constexpr //! grid 1; buffer 0 float 8 0; buffer 1 int 8 5 6 7 8
constant sampler s(filter::linear); kernel void k(device float *o [[buffer(0)]], const device int *iv [[buffer(1)]], uint g [[thread_position_in_grid]]) { o[g] = 1; }
