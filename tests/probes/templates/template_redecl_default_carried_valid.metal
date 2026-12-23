// EXPECT: valid
// DISASM: OpConstant %uint 1001
// Refs #579 (C++17 [dcl.fct.default]): the definition takes the default a declaration gives.
// clang++ -std=c++17 stores 1003.
#include <metal_stdlib>
using namespace metal;
template <typename T> uint f(T a, uint b = 2u);
template <typename T> uint f(T a, uint b) { return uint(a) + b + 1001u; }
kernel void template_redecl_default_carried_valid(device uint *o [[buffer(0)]]) {
	o[0] = f(0u);
}
