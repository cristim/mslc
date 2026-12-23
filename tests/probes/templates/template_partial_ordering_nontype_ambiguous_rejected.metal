// EXPECT: error ambiguous
// Two function templates with equally specialised open non-type class template arguments are ambiguous.
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> struct C { T a; };
template <typename R, int N, typename T> uint f(C<T, N>, R) { return 1u; }
template <typename R, int M, typename T, typename U> uint f(C<T, M>, U) { return 2u; }
kernel void template_partial_ordering_nontype_ambiguous_rejected(device uint *o [[buffer(0)]]) {
	C<uint, 3> c = { 1u };
	o[0] = f<uint, 3>(c, 1u);
}
