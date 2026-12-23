// EXPECT: valid
// A pointer to a column of a matrix in a buffer.
kernel void matrix_column_pointer(device float4x4 *o [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    device float4 *c = &o[i][1];
    *c = float4(1);
}
