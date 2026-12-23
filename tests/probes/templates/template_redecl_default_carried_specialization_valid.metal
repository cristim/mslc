// EXPECT: valid
// DISASM: OpConstant %uint 1001
// Refs #579: an explicit specialization sees the carried default of its primary template.
// clang++ -std=c++17 stores 1009.
#include <metal_stdlib>
using namespace metal;
template <typename T, typename U = uint> uint f(T a);
template <> uint f<float>(float a) { return 1001u + 8u; }
template <typename T, typename U> uint f(T a) { return 1u; }
kernel void template_redecl_default_carried_specialization_valid(device uint *o [[buffer(0)]]) {
	o[0] = f(1.0f);
}
