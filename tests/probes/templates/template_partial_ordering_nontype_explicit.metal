// EXPECT: valid
// DISASM-MATCH: OpReturnValue %uint_2
// DISASM-NO-MATCH: OpReturnValue %uint_1
// MSL 1.5 / C++17: partial ordering compares function templates as written, not with explicit arguments substituted (#583).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> struct C { T a; };
template <typename R, int N, typename T> uint f(C<T, N>, R) { return 1u; }
template <typename R, int N, typename T, typename U> uint f(C<T, 3>, U) { return 2u; }
kernel void template_partial_ordering_nontype_explicit(device uint *o [[buffer(0)]]) {
	C<uint, 3> c = { 1u };
	o[0] = f<uint, 3>(c, 1u);
}
