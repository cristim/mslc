// EXPECT: valid
// DISASM-MATCH: MatrixStride 16
//
// A float3x3 member of a struct in a buffer, between two scalars.
struct S { float a; float3x3 m; float b; };
kernel void matrix_struct_member_store(device S *p [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    p[i].m[1] = float3(1, 2, 3);
    p[i].m[2][1] = 9.0f;
    p[i].m[0].yz = float2(4, 5);
}
