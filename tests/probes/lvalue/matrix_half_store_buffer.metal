// EXPECT: valid
//
// half3x2 has a 4-byte column, not 8.
kernel void matrix_half_store_buffer(device half3x2 *o [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    o[i][2] = half2(1, 2);
    o[i][1][1] = 3;
}
