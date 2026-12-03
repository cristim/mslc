// EXPECT: valid
// DISASM-MATCH: OpTranspose %mat4v4float %
kernel void matrix_transpose_vector_product(device float4 *out [[buffer(0)]],
                                      device const float4x4 *m [[buffer(1)]],
                                      device const float4 *in [[buffer(2)]],
                                      uint i [[thread_position_in_grid]])
{
    out[i] = transpose(m[0]) * in[i];
}
