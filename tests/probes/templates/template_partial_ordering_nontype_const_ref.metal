// EXPECT: valid
// DISASM-MATCH: OpReturnValue %uint_3
// DISASM-NO-MATCH: OpReturnValue %uint_1
// DISASM-NO-MATCH: OpReturnValue %uint_2
// Bare C<T, N> in a const thread reference is ordered as written (#583), so the C<T, 3> overload wins.
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> struct C { T a; };
template <typename R, int N, typename T> uint f(const thread C<T, N> &, R) { return 1u; }
template <typename R, int N, typename T> uint f(thread T &, R) { return 2u; }
template <typename R, int N, typename T, typename U> uint f(const thread C<T, 3> &, U) { return 3u; }
kernel void template_partial_ordering_nontype_const_ref(device uint *o [[buffer(0)]]) {
	const C<uint, 3> c = {1u};
	o[0] = f<uint, 3>(c, 1u);
}
