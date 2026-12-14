// EXPECT: valid
//
// alignas that depends on a parameter on both declarations is not compared at the declaration. Apple accepts it.
template <typename X> struct alignas(sizeof(X) * 4) P;
template <typename X> struct alignas(sizeof(X) * 4) P { X a; };
static_assert(alignof(P<float>) == 16, "dependent");
kernel void alignas_forward_decl_template_dependent_valid(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
