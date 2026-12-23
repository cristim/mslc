// EXPECT: valid
// DISASM-MATCH: OpReturnValue %uint_1
// DISASM-NO-MATCH: OpReturnValue %uint_2
// An unbound non-type template parameter must not leak into a constexpr function template call inside a signature.
#include <metal_stdlib>
using namespace metal;
template <int N> constexpr int pick() { return N == 0 ? 1 : 2; }
template <typename T, int N> struct C { T a; };
template <typename R, int N, typename T> uint g(C<T, pick<N>()>, R) { return 1u; }
template <typename R, int N, typename T> uint g(C<T, 1>, R) { return 2u; }
kernel void template_deduce_class_nontype_constexpr_call(device uint *o [[buffer(0)]]) {
	C<uint, 2> c = { 1u };
	o[0] = g<uint, 5>(c, 1u);
}
