// EXPECT: valid
//
// A declaration of a class template whose alignas or aligned depends on a parameter takes no part in the rules
// between declarations: nothing before it is compared with or inherited by what follows it (clang's
// mergeAlignedAttrs returns at a dependent alignment). Apple accepts each of these, with these values.
template <int N> struct alignas(16) A;
template <int N> struct alignas(N) A;
template <int N> struct A { float a; };
static_assert(alignof(A<32>) == 4, "a plain definition after the dependent declaration");
template <int N> struct alignas(16) B;
template <int N> struct alignas(N) B;
template <int N> struct alignas(8) B { float a; };
static_assert(alignof(B<32>) == 8, "8 is not compared with the 16 before the dependent declaration");
template <int N> struct alignas(16) C;
template <int N> struct C;
template <int N> struct alignas(N) C;
template <int N> struct C { float a; };
static_assert(alignof(C<32>) == 4, "nor is the 16 a plain declaration inherited");
template <int N> struct __attribute__((aligned(16))) D;
template <int N> struct alignas(N) D;
template <int N> struct D { float a; };
static_assert(alignof(D<32>) == 4, "an aligned before it is not inherited");
template <int N> struct __attribute__((aligned(16))) E;
template <int N> struct alignas(N) E { float a; };
static_assert(alignof(E<8>) == 8, "nor by a dependent definition");
template <int N> struct alignas(16) F;
template <int N> struct __attribute__((aligned(N))) F;
template <int N> struct F { float a; };
static_assert(alignof(F<32>) == 4, "a dependent aligned does the same");
template <int N> struct alignas(16) G { float a; };
template <int N> struct alignas(N) G;
template <int N> struct alignas(8) G;
static_assert(alignof(G<32>) == 16, "after the definition too");
template <int N> struct alignas(N) H { float a; };
template <int N> struct alignas(16) H;
static_assert(alignof(H<32>) == 32, "and a dependent alignas on the definition is an alignas on it");
template <int N> struct __attribute__((aligned(N))) I { float a; };
template <int N> struct alignas(16) I;
static_assert(alignof(I<32>) == 32, "as a dependent aligned is");
template <int N> struct alignas(16) J;
template <int N> struct alignas(N) J;
template <int N> struct alignas(8) J;
template <int N> struct alignas(8) J { float a; };
static_assert(alignof(J<32>) == 8, "the declarations after it agree among themselves");
kernel void alignas_forward_decl_template_dependent_restarts_valid(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
