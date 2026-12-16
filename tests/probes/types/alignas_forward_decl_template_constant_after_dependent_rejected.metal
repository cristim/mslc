// EXPECT: error 'alignas' must be specified on definition
//
// The declarations after a dependent one are held to the rules among themselves: the alignas(16) has to be on the
// definition. Apple refuses it with the same words.
template <int N> struct alignas(N) P;
template <int N> struct alignas(16) P;
template <int N> struct P { float a; };
kernel void alignas_forward_decl_template_constant_after_dependent_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
