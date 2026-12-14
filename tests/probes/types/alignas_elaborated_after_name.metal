// EXPECT: valid
//
// alignas after the name of an elaborated local, "struct S s alignas(16);". Apple: alignof(s) 16.
struct S { float a; };
kernel void alignas_elaborated_after_name(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    struct S s alignas(16) = { 2.0 };
    static_assert(alignof(s) == 16, "after the name");
    out[i] = s.a;
}
