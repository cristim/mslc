// EXPECT: error is ambiguous
// Refs #580: the first signature cannot be read without the explicit arguments, so both are compared with them
// put in. C++ takes the second and stores 2; ordering only the first with its arguments would pick it.
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> struct C { T a; };
template <typename R, int N, typename T> uint f(C<T, N>, R) { return 1u; }
template <typename R, int N, typename T> uint f(C<T, 3>, R) { return 2u; }
kernel void template_partial_ordering_mixed_explicit_rejected(device uint *o [[buffer(0)]]) {
	C<uint, 3> c = {1u};
	o[0] = f<uint, 3>(c, 1u);
}
