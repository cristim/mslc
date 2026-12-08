// EXPECT: valid
//
// Compound assignment and ++ and -- on a column and on an element of a buffer matrix.
kernel void matrix_element_compound_buffer(device float4x4 *o [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    o[i][1] *= 2.0f;
    o[i][2][3] += 1.0f;
    o[i][0][1]++;
    --o[i][3][0];
}
