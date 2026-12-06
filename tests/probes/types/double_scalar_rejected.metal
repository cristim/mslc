// EXPECT: error 'double' is not supported in Metal
// Negative control: Apple reports "'double' is not supported in Metal".
kernel void double_scalar_rejected(device const double* in [[buffer(0)]],
                                   device double* out [[buffer(1)]],
                                   uint i [[thread_position_in_grid]])
{ out[i] = in[i]; }
