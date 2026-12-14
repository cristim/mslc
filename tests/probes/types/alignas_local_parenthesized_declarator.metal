// EXPECT: valid
//
// alignas before a declarator in parentheses. Apple: alignof(a) 16.
kernel void alignas_local_parenthesized_declarator(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    alignas(16) float(a);
    a = 1.0f;
    static_assert(alignof(a) == 16, "leading");
    out[i] = a;
}
