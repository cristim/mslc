// EXPECT: valid
// DISASM: OpStore
// Deducing a non-type template parameter N from a class template instance C<T, N>, including repeated N and partial ordering.
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> struct C { T a; };
template <typename T, int N> uint getN(C<T, N>) { return uint(N); }
template <typename T, typename U, int N> uint sameN(C<T, N>, C<U, N>) { return uint(N) + 10u; }
template <typename T, int N> uint pick(C<T, N>) { return 1u; }
template <typename T> uint pick(C<T, 3>) { return 2u; }
kernel void template_deduce_class_nontype(device uint *o [[buffer(0)]]) {
	C<uint, 4> c4 = { 1u };
	C<float, 4> f4 = { 1.0f };
	C<uint, 3> c3 = { 2u };
	o[0] = getN(c4);
	o[1] = sameN(c4, f4);
	o[2] = pick(c3);
	o[3] = pick(c4);
}
