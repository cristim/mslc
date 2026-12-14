// EXPECT: valid
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 2 Offset 32
// "} __attribute__((aligned(N)));" after the body of a class template, an explicit and a partial specialization.
// Every value is Apple's. It raises the alignment and pads the size of each instance, has no effect below the
// natural alignment (B<float>), may depend on a parameter (C), combines with what is ahead of the name by taking
// the largest (D), and is not inherited by a specialization (A<int>, E<float, float>).
template <typename T> struct A { T a; } __attribute__((aligned(16)));
template <> struct A<int> { int a; };
template <> struct A<short> { short a; } __attribute__((aligned(8)));
template <typename T> struct B { T a; } __attribute__((aligned(2)));
template <int N> struct C { float a; } __attribute__((aligned(N)));
template <typename T> struct alignas(8) D { T a; } __attribute__((aligned(32)));
template <typename T, typename U> struct E { T a; };
template <typename T> struct E<T, int> { T a; } __attribute__((aligned(16)));
template <typename T> struct F;
template <typename T> struct F { T a; } __attribute__((aligned(16), frobnicate));
struct U { char c; A<float> s; char d; };
static_assert(alignof(A<float>) == 16 && sizeof(A<float>) == 16 && alignof(A<uint>) == 16, "the template");
static_assert(alignof(A<int>) == 4 && alignof(A<short>) == 8, "explicit specializations");
static_assert(alignof(B<float>) == 4 && sizeof(B<float>) == 4 && alignof(B<bool>) == 2, "below the natural alignment");
static_assert(alignof(C<16>) == 16 && alignof(C<8>) == 8, "dependent");
static_assert(alignof(D<float>) == 32 && sizeof(D<float>) == 32, "with alignas");
static_assert(alignof(E<float, int>) == 16 && alignof(E<float, float>) == 4, "a partial specialization");
static_assert(alignof(F<float>) == 16, "after a forward declaration");
static_assert(sizeof(U) == 48, "as a member");
kernel void alignas_gnu_class_template_closing(device float *out [[buffer(0)]], device U *pu [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    C<16> c = { 1 };
    out[i] = pu[i].s.a + float(pu[i].d) + c.a;
}
