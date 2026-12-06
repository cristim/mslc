// EXPECT: valid
// DISASM: OpMemberDecorate
// DISASM-MATCH: MatrixStride 16
//
// o[i][1][2] = x stores one float of a float4x4 in a buffer: an access chain to the column,
// then to the lane, and no other lane of the matrix changes (diffcheck against Apple: equal).
kernel void matrix_element_store_buffer(device float4x4 *o [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    o[i][1][2] = 3.0f;
}
