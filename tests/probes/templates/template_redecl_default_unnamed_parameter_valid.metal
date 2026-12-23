// EXPECT: valid
// Refs #579: a definition may leave a defaulted parameter unnamed, template or not (clang++: 1007, 1003).
// DISASM: OpConstant %uint 1001
// DISASM: OpConstant %uint 1003
#include <metal_stdlib>
using namespace metal;
template <typename T> uint f(T a, uint tag = 0u);
template <typename T> uint f(T a, uint) { return uint(a) + 6u; }
uint g(uint a, uint = 0u) { return a; }
kernel void template_redecl_default_unnamed_parameter_valid(device uint *o [[buffer(0)]]) {
	o[0] = f(1001u);
	o[1] = g(1003u);
}
