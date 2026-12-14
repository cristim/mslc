// EXPECT: valid
//
// alignas before an elaborated struct type, "alignas(16) struct S s;". Apple: alignof(s) 16.
struct S { float a; };
kernel void alignas_elaborated_local(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    alignas(16) struct S s = { 2.0 };
    static_assert(alignof(s) == 16, "leading");
    out[i] = s.a;
}
