// EXPECT: error static assertion failed: packed
//
// Negative control for auto_packed_vector_sizeof: the auto is a packed_float3, 12 bytes, not the 16 of a float3.
// Apple: "static assertion failed due to requirement 'sizeof (copy) == 16'".
kernel void auto_packed_vector_sizeof_static_assert_failed_rejected(device float *out [[buffer(0)]],
    uint i [[thread_position_in_grid]])
{
    packed_float3 pk = packed_float3(1.0f, 2.0f, 3.0f);
    auto copy = pk;
    static_assert(sizeof(copy) == 16, "packed");
    out[i] = copy.x;
}
