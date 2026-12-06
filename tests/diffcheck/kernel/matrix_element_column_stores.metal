// Stores to one element or one column of a matrix in a buffer, a struct member and a threadgroup, read
// back by value: a wrong MatrixStride or a transposed lowering is spirv-val-valid and differs here.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=16 local=8 seed=1 cases=6 elems=64
struct S { float a; float3x3 m; float b; };
kernel void matrix_element_column_stores(device float4x4 *w [[buffer(0)]], device S *s [[buffer(1)]],
                                         device half3x2 *h [[buffer(2)]], device float4x4 *shared [[buffer(3)]],
                                         device float *tg [[buffer(4)]],
                                         uint i [[thread_position_in_grid]], uint l [[thread_position_in_threadgroup]])
{
    w[i][1][2] = 3.0f;
    w[i][3] = float4(1, 2, 3, 4);
    w[i][2].xy = float2(5, 6);
    w[i][1] *= 2.0f;
    w[i][2][3] += 1.0f;
    w[i][0][1]++;
    --w[i][3][0];
    s[i].m[1] = float3(1, 2, 3);
    s[i].m[2][1] = 9.0f;
    s[i].m[0].yz = float2(4, 5);
    h[i][2] = half2(1, 2);
    h[i][1][1] = 3;
    shared[i][i & 3] = float4(7);
    shared[i][(i + 1) & 3][2] = 1.0f;
    threadgroup float4x4 m;
    if (l == 0) { m[1][2] = 3.0f; m[3] = float4(1, 2, 3, 4); }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    tg[i] = m[1][2] + m[3][1];
}
