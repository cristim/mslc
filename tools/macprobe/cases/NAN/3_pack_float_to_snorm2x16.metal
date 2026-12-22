// NAN: NaN from a buffer in each place in turn //! modes safe fast; grid 64; buffer 0 uint 128; buffer 1 float 64 nan
kernel void k(device uint *o [[buffer(0)]], const device float *a [[buffer(1)]], uint g [[thread_position_in_grid]]) { float n = a[g]; o[g * 2 + 0] = pack_float_to_snorm2x16(float2(n, 0.25f)); o[g * 2 + 1] = pack_float_to_snorm2x16(float2(0.25f, n)); }
