// EXPECT: error is ambiguous
// Refs #580: with a computed non-type expression N + 1, compared with the explicit arguments put in, the first
// beats the third, whose U is still open. The const of its reference must not let it beat the second as well:
// C++ takes the third and stores 3. Bare C<T, N> is ordered as written (#583).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> struct C { T a; };
template <typename R, int N, typename T> uint f(const thread C<T, N + 1> &, R) { return 1u; }
template <typename R, int N, typename T> uint f(thread T &, R) { return 2u; }
template <typename R, int N, typename T, typename U> uint f(const thread C<T, 3> &, U) { return 3u; }
kernel void template_partial_ordering_substituted_const_rejected(device uint *o [[buffer(0)]]) {
	const C<uint, 3> c = {1u};
	o[0] = f<uint, 2>(c, 1u);
}
