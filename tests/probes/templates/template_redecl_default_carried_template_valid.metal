// EXPECT: valid
// DISASM: OpConstant %uint 1001
// Refs #579: the same for a template parameter's default, also when the declaration comes last.
// clang++ -std=c++17 stores 1005.
#include <metal_stdlib>
using namespace metal;
template <typename T> uint f() { return uint(sizeof(T)) + 1001u; }
template <typename U = uint> uint f();
kernel void template_redecl_default_carried_template_valid(device uint *o [[buffer(0)]]) {
	o[0] = f<>();
}
