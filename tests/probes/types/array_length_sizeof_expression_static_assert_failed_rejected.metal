// EXPECT: error static assertion failed: sixteen floats
//
// Negative control for array_length_sizeof_expression: alignof(t.b) is 16, so the array is 64 bytes, not 16. Apple:
// "static assertion failed due to requirement 'sizeof (a) == 16'".
struct T { float a; alignas(16) float b; };

kernel void array_length_sizeof_expression_static_assert_failed_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    T t;
    t.a = 1.0f;
    float a[alignof(t.b)];
    static_assert(sizeof(a) == 16, "sixteen floats");
    a[0] = t.a;
    out[i] = a[0];
}
