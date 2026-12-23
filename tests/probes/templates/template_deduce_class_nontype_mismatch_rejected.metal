// EXPECT: error no matching
// Repeated non-type parameter N in C<T, N>, C<U, N> must deduce the same value.
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> struct C { T a; };
template <typename T, typename U, int N> uint sameN(C<T, N>, C<U, N>) { return uint(N); }
kernel void template_deduce_class_nontype_mismatch_rejected(device uint *o [[buffer(0)]]) {
	C<uint, 2> c2 = { 1u };
	C<uint, 3> c3 = { 2u };
	o[0] = sameN(c2, c3);
}
