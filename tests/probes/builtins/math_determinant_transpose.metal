// EXPECT: valid
// determinant is GLSL.std.450 Determinant on a square matrix, transpose is OpTranspose, and
// a non-square matrix transposes to the swapped shape. Float and half.
// DISASM-MATCH: OpExtInst %float %[0-9]+ Determinant %
// DISASM-MATCH: OpExtInst %half %[0-9]+ Determinant %
// DISASM-MATCH: OpTranspose %mat3v2float %
// DISASM-MATCH: OpTranspose %mat2v3float %
#include <metal_stdlib>
using namespace metal;
kernel void math_matrix(
    device const float2x3* a [[buffer(0)]],
    device const float3x3* b [[buffer(1)]],
    device const half2x2* c [[buffer(2)]],
    device float* out [[buffer(3)]],
    device half* hout [[buffer(4)]],
    device float3x2* t [[buffer(5)]],
    uint i [[thread_position_in_grid]])
{
    t[i] = transpose(a[i]);
    float2x3 round = transpose(t[i]);
    out[i] = determinant(b[i]) + round[0][0] + determinant(metal::transpose(b[i]));
    hout[i] = determinant(c[i]);
}
