// EXPECT: error the index 4 is outside a matrix of 4 columns
kernel void matrix_column_store_out_of_range_rejected(device float4x4 *o [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    o[i][4] = float4(1);
}
