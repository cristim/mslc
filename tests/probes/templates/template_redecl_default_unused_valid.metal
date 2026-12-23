// EXPECT: valid
// DISASM: OpConstant %uint 1001
// DISASM: OpConstant %uint 2001
// DISASM: OpConstant %uint 3001
// DISASM: OpConstant %uint 4001
// Refs #579: a default only a declaration gives is no error while no call needs it: not called, every argument
// passed, or the template argument deduced or given. clang++ -std=c++17 stores 1003 2005 3005 4005.
#include <metal_stdlib>
using namespace metal;
template <typename T> uint unused(T a, T b = T(0));
template <typename T> uint unused(T a, T b) { return uint(a + b); }
template <typename T> uint full(T a, T b = T(0));
template <typename T> uint full(T a, T b) { return uint(a + b) + 1001u; }
template <typename T = float> uint deduced(T a);
template <typename T> uint deduced(T a) { return uint(a) + uint(sizeof(T)) + 2001u; }
template <typename T> uint later(T a) { return uint(a) + uint(sizeof(T)) + 3001u; }
template <typename T = float> uint later(T a);
template <typename T = float> uint given();
template <typename T> uint given();
template <typename T> uint given() { return uint(sizeof(T)) + 4001u; }
kernel void template_redecl_default_unused_valid(device uint *o [[buffer(0)]]) {
	o[0] = full(1u, 1u);
	o[1] = deduced(0u);
	o[2] = later(0u);
	o[3] = given<uint>();
}
