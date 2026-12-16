// EXPECT: valid
//
// The declarations of an explicit or partial specialization are not compared with each other and its definition
// inherits nothing from them: an alignas on the declaration alone, a different one on the definition, and an
// aligned on the declaration are all accepted by Apple, with the definition's own alignment.
template <typename T> struct P { T a; };
template <> struct alignas(16) P<float>;
template <> struct P<float> { float a; };
template <> struct alignas(16) P<int>;
template <> struct alignas(8) P<int> { int a; };
template <> struct __attribute__((aligned(16))) P<uint>;
template <> struct P<uint> { uint a; };
template <> struct P<short> { short a; };
template <> struct alignas(16) P<short>;
static_assert(alignof(P<float>) == 4 && alignof(P<int>) == 8 && alignof(P<uint>) == 4 && alignof(P<short>) == 2, "");
template <typename T, int N> struct Q { T a; };
template <typename T> struct alignas(16) Q<T, 4>;
template <typename T> struct Q<T, 4> { T a; };
static_assert(alignof(Q<float, 4>) == 4, "a partial specialization");
kernel void alignas_template_specialization_declarations_not_compared_valid(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
