// EXPECT: valid
// DISASM: OpConstant %uint 1001
// Refs #579: a function that takes the call still wins over the template's default.
// clang++ -std=c++17 stores 6 1003.
#include <metal_stdlib>
using namespace metal;
uint f(uint a) { return a; }
template <typename T> uint f(T a, T b = T(2));
template <typename T> uint f(T a, T b) { return uint(a + b) + 1001u; }
kernel void template_redecl_default_carried_beside_function_valid(device uint *o [[buffer(0)]]) {
	o[0] = f(6u);
	o[1] = f<uint>(0u);
}
