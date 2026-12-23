// EXPECT: valid
// Refs #552 (clang++ -std=c++17): "::m<", "metal::vec<" and a list without a comma open an argument
// list whatever a parameter is called; the "<" after the parameter itself compares.
// Another reading gives g, q or h another number of arguments, which is an error. o is 157, 26.
#include <metal_stdlib>
using namespace metal;
template <int A, int B> uint m(uint x) { return x * uint(A) + uint(B); }
namespace N { template <int A> uint two(uint a, uint b) { return a * uint(A) + b; } }
uint g(uint a, uint b) { return a * 10u + b; }
uint q(uint2 a, uint2 b) { return a.x + b.y; }
uint h(bool a, bool b, bool c) { return uint(a) * 4u + uint(b) * 2u + uint(c); }
template <typename... Ts> uint lists(uint m, uint vec, Ts... xs) {
	return g(::m<10, 2>(xs)...) + q(metal::vec<uint, 2>(xs)...) + N::two<3>(xs...) + m * 7u;
}
template <typename... Ts> uint compares(uint m, Ts... xs) { return h(m < 4u, m > (xs)...) + m * 10u; }
kernel void parameter_pack_qualified_lists(device uint *o [[buffer(0)]]) {
	o[0] = lists(1u, 0u, 1u, 2u);
	o[1] = compares(2u, 1u, 3u);
}
