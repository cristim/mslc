// EXPECT: valid
//
// A threadgroup float4x4 written by column and by element.
kernel void matrix_threadgroup_store(device float *o [[buffer(0)]], uint i [[thread_position_in_grid]],
                                     uint l [[thread_position_in_threadgroup]])
{
    threadgroup float4x4 m;
    if (l == 0) { m[1][2] = 3.0f; m[3] = float4(1, 2, 3, 4); }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    o[i] = m[1][2] + m[3][1];
}
