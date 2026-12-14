// EXPECT: valid
//
// alignof and sizeof of a conditional whose arms are one struct type. Apple accepts it.
struct T { float a; };
struct U { alignas(16) float a; };
kernel void alignas_alignof_conditional_struct_body(device float *o [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    T t;
    U u;
    static_assert(alignof(i ? t : t) == 4 && sizeof(i ? t : t) == 4, "T");
    static_assert(alignof(i ? u : u) == 16 && sizeof(i ? u : u) == 16, "U");
    o[i] = t.a + u.a;
}
kernel void alignas_alignof_conditional_struct(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
