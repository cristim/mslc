// EXPECT: valid
//
// An elaborated struct type as an explicit template argument, "id<struct F>(f)". Apple accepts it.
struct F { float a; };
template <typename T> T id(T x) { return x; }
kernel void template_argument_elaborated_struct(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    F f;
    f.a = 1.0f;
    out[i] = id<struct F>(f).a;
}
