// EXPECT: error the length of the constexpr, static or threadgroup array "a" is the size of an expression
//
// A threadgroup array's Workgroup variable is reserved before the kernel is lowered, from the type the parser read,
// so a length that waits for lowering would leave it one element long. Apple accepts this (64 floats); mslc is
// deliberately stricter and says so.
kernel void array_length_sizeof_expression_threadgroup_rejected(device float *out [[buffer(0)]],
    uint id [[thread_position_in_grid]], uint lid [[thread_index_in_threadgroup]])
{
    int x = 0;
    threadgroup float a[sizeof(x + 0) * 16];
    a[lid] = id;
    threadgroup_barrier(mem_flags::mem_threadgroup);
    out[id] = a[63u - lid];
}
