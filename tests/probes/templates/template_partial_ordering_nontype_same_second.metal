// EXPECT: valid
// DISASM-MATCH: OpReturnValue %uint_2
// DISASM-NO-MATCH: OpReturnValue %uint_1
// Bare C<T, N> beside C<T, 3> with the same second parameter R is ordered as written (#583), picking 2.
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> struct C { T a; };
template <typename R, int N, typename T> uint f(C<T, N>, R) { return 1u; }
template <typename R, int N, typename T> uint f(C<T, 3>, R) { return 2u; }
kernel void template_partial_ordering_nontype_same_second(device uint *o [[buffer(0)]]) {
	C<uint, 3> c = {1u};
	o[0] = f<uint, 3>(c, 1u);
}
