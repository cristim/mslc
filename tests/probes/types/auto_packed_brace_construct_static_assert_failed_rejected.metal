// EXPECT: error static assertion failed: a braced packed vector
//
// Negative control for auto_packed_brace_construct: the auto is a packed_float3, 12 bytes, so the array is 48 bytes
// and not the 64 a float3 would give. Apple: "static assertion failed due to requirement 'sizeof (arr) == 64'".
kernel void auto_packed_brace_construct_static_assert_failed_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    auto a = packed_float3{1.0f, 2.0f, 3.0f};
    float arr[sizeof(a)];
    static_assert(sizeof(arr) == 64, "a braced packed vector");
    arr[0] = a.x;
    out[i] = arr[0];
}
