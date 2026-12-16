// EXPECT: valid
//
// Two declarations of a class template whose alignas depend on a parameter are not compared with each other, even
// when they differ: the definition's is the one an instance has. Apple: 64 and 32.
template <int N> struct alignas(N) P;
template <int N> struct alignas(2 * N) P { float a; };
static_assert(alignof(P<32>) == 64, "the definition's 2 * N");
template <int N> struct alignas(N) Q;
template <int N> struct alignas(2 * N) Q;
template <int N> struct alignas(N) Q { float a; };
static_assert(alignof(Q<32>) == 32, "the definition's N");
kernel void alignas_forward_decl_template_two_dependent_valid(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
