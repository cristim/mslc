// EXPECT: valid
// DISASM-MATCH: OpAccessChain %_ptr_PhysicalStorageBuffer_v4float %[0-9a-z_]+ %[0-9a-z_]+
//
// A column picked at run time is a dynamic index into the matrix.
kernel void matrix_column_store_dynamic(device float4x4 *o [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    o[0][i & 3][1] = 1.0f;
    o[1][i & 3] = float4(7);
}
