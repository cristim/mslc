// EXPECT: valid
// DISASM: OpConstant %uint 1001
// DISASM: OpConstant %uint 2001
// DISASM: OpConstant %uint 3001
// Refs #579: the definition is the body of every call, with a declaration after it, with three declarations,
// and for a call between a declaration and the definition.
// clang++ -std=c++17 stores 1002 2002 3002.
#include <metal_stdlib>
using namespace metal;
template <typename T> uint first(T a) { return uint(a) + 1001u; }
template <typename U> uint first(U);
template <typename T> uint thrice(T);
template <class U> uint thrice(U u);
template <typename V> uint thrice(const V v) { return uint(v) + 2001u; }
template <typename T> uint between(T);
uint caller() { return between(1u); }
template <typename U> uint between(U u) { return uint(u) + 3001u; }
kernel void template_redecl_order_valid(device uint *o [[buffer(0)]]) {
	o[0] = first(1u);
	o[1] = thrice(1u);
	o[2] = caller();
}
