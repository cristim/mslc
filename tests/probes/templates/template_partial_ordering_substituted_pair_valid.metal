// EXPECT: valid
// DISASM: OpConstant %uint 1001
// Refs #580: the same fallback resolves what it did before. clang++ -std=c++17 stores 1001.
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> struct C { T a; };
template <typename R, int N, typename T> uint f(thread C<T, N> &, R) { return 1001u; }
template <typename R, int N, typename T> uint f(thread T &, R) { return 2001u; }
kernel void template_partial_ordering_substituted_pair_valid(device uint *o [[buffer(0)]]) {
	C<uint, 3> c = {1u};
	o[0] = f<uint, 3>(c, 1u);
}
