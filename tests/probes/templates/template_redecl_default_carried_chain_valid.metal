// EXPECT: valid
// DISASM: OpConstant %uint 1001
// DISASM: OpConstant %uint 2001
// Refs #579: the definition gathers the defaults of every declaration before it, for function and
// template parameters. clang++ -std=c++17 stores 1003 2009.
#include <metal_stdlib>
using namespace metal;
template <typename T> uint f(T a, T b = T(2));
template <typename T> uint f(T, T);
template <typename T> uint f(T a, T b) { return uint(a + b) + 1001u; }
template <typename T = uint, typename U> uint g(U);
template <typename V, typename W = V> uint g(W);
template <typename X, typename Y> uint g(Y y) { return uint(sizeof(X) + sizeof(Y)) + uint(y) + 2001u; }
kernel void template_redecl_default_carried_chain_valid(device uint *o [[buffer(0)]]) {
	o[0] = f(0u);
	o[1] = g(0u);
}
