// EXPECT: error the value of ++ or -- whose operand has a call, an increment or an assignment in it
kernel void k(device int* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ int j = 0; out[i] = out[j++]++; }
