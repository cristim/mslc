// EXPECT: error static assertion failed: member through an address
//
// Negative control for alignof_through_address: (&t)->b is the member b, aligned to 16 by its alignas, so asserting
// the alignment of a float fails. Apple: "static assertion failed due to requirement 'alignof((&t)->b) == 4'".
struct T { float a; alignas(16) float b; };

kernel void alignof_through_address_static_assert_failed_rejected(device float *out [[buffer(0)]],
    uint i [[thread_position_in_grid]])
{
    T t;
    t.a = 1.0f;
    static_assert(alignof((&t)->b) == 4, "member through an address");
    out[i] = t.a;
}
