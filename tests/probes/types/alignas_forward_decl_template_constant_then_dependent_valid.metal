// EXPECT: valid
//
// A constant alignas on the forward declaration and a dependent one on the definition are not compared at the
// declaration. Apple accepts it; alignof(P<16>) is 16.
template <int N> struct alignas(16) P;
template <int N> struct alignas(N) P { float a; };
static_assert(alignof(P<16>) == 16, "dependent definition");
kernel void alignas_forward_decl_template_constant_then_dependent_valid(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
