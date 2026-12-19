// EXPECT: valid
// DISASM-MATCH: OpCompositeConstruct %mat3v3float
//
// m.columns[i] is the column i of a matrix, as m[i] is: a matrix member named columns holds the array of its columns, so
// a shader written for the simd matrix types compiles unchanged. The column is a value here, and its xyz is a swizzle.
kernel void matrix_columns_member(device float3 *out [[buffer(0)]], constant float4x4 &m [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    float3x3 normalMatrix = float3x3(m.columns[0].xyz, m.columns[1].xyz, m.columns[2].xyz);
    out[i] = normalMatrix * float3(1.0, 2.0, 3.0) + m.columns[3].xyz;
}
