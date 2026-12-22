// NAN: NaN from a constant local array //! modes safe fast; grid 64; buffer 0 uint 128
kernel void k(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) { const float c[4] = {NAN, NAN, NAN, NAN}; float n = c[g % 4]; o[g * 2 + 0] = pack_float_to_snorm2x16(float2(n, 0.25f)); o[g * 2 + 1] = pack_float_to_snorm2x16(float2(0.25f, n)); }
