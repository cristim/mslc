// EXPECT: valid
// DISASM-MATCH: MatrixStride 16
//
// A whole column of a float4x4 in a buffer, written with and without a swizzle.
kernel void matrix_column_store_buffer(device float4x4 *o [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    o[i][3] = float4(1, 2, 3, 4);
    o[i][2].xy = float2(5, 6);
}
