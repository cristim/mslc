// EXPECT: error 'alignas' must be specified on definition
//
// An alignas after a definition that has none is refused whether or not it depends on a parameter. Apple refuses
// it with the same words.
template <int N> struct P { float a; };
template <int N> struct alignas(N) P;
kernel void alignas_forward_decl_template_dependent_after_plain_def_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
