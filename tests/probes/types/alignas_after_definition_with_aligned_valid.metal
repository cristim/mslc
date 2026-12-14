// EXPECT: valid
//
// An alignas after the definition needs an alignment on the definition, and an aligned attribute is one (clang
// asks whether the definition has the attribute, of either spelling). The later alignas changes nothing, even when
// it differs. Apple: 8 for both.
struct __attribute__((aligned(8))) S { float a; };
struct alignas(16) S;
static_assert(alignof(S) == 8, "the definition's aligned");
template <int N> struct __attribute__((aligned(8))) P { float a; };
template <int N> struct alignas(8) P;
static_assert(alignof(P<1>) == 8, "the same for a class template");
kernel void alignas_after_definition_with_aligned_valid(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
