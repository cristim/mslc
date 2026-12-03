// EXPECT: error ++ and -- do not apply to a bool
kernel void k(device int* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ bool b = i > 1u; out[i] = int(b++); }
