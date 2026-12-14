// EXPECT: valid
//
// An alignas that depends on a parameter on a forward declaration is not a given alignas for the "must be on the
// definition" rule. Apple accepts a plain definition; alignof(P<32>) is 4.
template <int N> struct alignas(N) P;
template <int N> struct P { float a; };
static_assert(alignof(P<32>) == 4, "dependent forward declaration");
kernel void alignas_forward_decl_template_dependent_plain_def_valid(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
