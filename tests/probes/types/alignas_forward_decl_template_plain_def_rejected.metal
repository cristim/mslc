// EXPECT: error must be specified on definition
//
// A class template declared with alignas and defined without it is refused. Apple refuses it with the same words.
template <typename T> struct alignas(16) Tp;
template <typename T> struct Tp { T a; };
kernel void alignas_forward_decl_template_plain_def_rejected(device float *out [[buffer(0)]], device Tp<float> *p [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    out[i] = p[0].a;
}
