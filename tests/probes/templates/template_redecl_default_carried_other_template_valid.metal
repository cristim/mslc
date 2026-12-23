// EXPECT: valid
// DISASM: OpConstant %uint 1001
// Refs #579: a template that cannot take the call is not held up by its default.
// clang++ -std=c++17 stores 1008.
#include <metal_stdlib>
using namespace metal;
template <typename T> uint f(vec<T, 2> p, uint b = 1u);
template <typename T> uint f(vec<T, 2> p, uint b) { return b; }
template <typename T> uint f(T a) { return 1001u + uint(sizeof(T)) + 3u; }
kernel void template_redecl_default_carried_other_template_valid(device uint *o [[buffer(0)]]) {
	o[0] = f(6u);
}
