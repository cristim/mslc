// EXPECT: error is & of something that is not a whole buffer
//
// Apple takes &o[i][1]; a pointer to a column stays loud here (known-issues).
kernel void matrix_column_pointer_rejected(device float4x4 *o [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    device float4 *c = &o[i][1];
    *c = float4(1);
}
