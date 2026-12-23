// EXPECT: valid
// DISASM: OpConstant %uint 1000
// DISASM: OpConstant %uint 2000
// DISASM: OpConstant %uint 3000
// DISASM-MATCH: (%[0-9]+) = OpBitcast %uint %int_1[^0-9_][^%]*%[0-9]+ = OpFunctionCall %uint %[0-9]+ %uint_0[_0-9]* %[0-9]+
// DISASM-MATCH: = OpUConvert %uint %ulong_4[^0-9_][^%]*%[0-9]+ = OpFunctionCall %uint %[0-9]+ %uint_0[_0-9]* %[0-9]+
// Refs #579: the template parameter a default names is the definition's, also one it leaves unnamed
// or one that swaps names. clang++ -std=c++17 stores 1001 2004 3004.
#include <metal_stdlib>
using namespace metal;
template <typename T> uint f(T a, T b = T(1));
template <typename U> uint f(U x, U y) { return uint(x) + uint(y) + 1000u; }
template <typename T, typename R = T> uint g();
template <typename, typename S> uint g() { return uint(sizeof(S)) + 2000u; }
template <typename A, typename B> uint h(A, B b = B(sizeof(A)));
template <typename B, typename A> uint h(B x, A y) { return uint(y) + 3000u; }
kernel void template_redecl_default_carried_renamed_valid(device uint *o [[buffer(0)]]) {
	o[0] = f(0u);
	o[1] = g<uint>();
	o[2] = h<uint, uint>(0u);
}
