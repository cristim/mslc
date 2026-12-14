// EXPECT: error static assertion failed: the vector arm
//
// Negative control for sizeof_conditional_scalar_vector: the conditional is a float4, 16 bytes, not the float arm.
// Apple: "static assertion failed due to requirement 'sizeof (c ? x : v) == 4'".
kernel void sizeof_conditional_scalar_vector_static_assert_failed_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    bool c = i > 1u;
    float x = 1.0f;
    float4 v = float4(1.0f);
    static_assert(sizeof(c ? x : v) == 4, "the vector arm");
    out[i] = x + v.x;
}
