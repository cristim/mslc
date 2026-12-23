// EXPECT: valid
// Refs #579: an enable_if default only a declaration gives drops the template, and another function wins (clang++: 1008, 1009).
// DISASM: OpConstant %uint 1008
// DISASM: OpConstant %uint 1009
#include <metal_stdlib>
using namespace metal;
template <typename T, typename = enable_if_t<is_floating_point_v<T>>> uint f(T a);
uint f(uint a) { return 1008u; }
template <typename T, typename> uint f(T a) { return 1u; }
template <typename T, typename U = enable_if_t<is_floating_point_v<T>>> uint g(T a);
template <typename T> enable_if_t<!is_floating_point_v<T>, uint> g(T a) { return 1009u; }
template <typename T, typename U> uint g(T a) { return 1u; }
kernel void template_redecl_default_sfinae_beside_function_valid(device uint *o [[buffer(0)]]) {
	o[0] = f(6u);
	o[1] = g(6u);
}
