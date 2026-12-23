// EXPECT: valid
// Refs #579: defaults that are not carried over matter only where a call takes one (clang++: 1001, 1002, 2, 8, 4).
// DISASM: OpConstant %uint 1001
// DISASM: OpConstant %uint 1002
#include <metal_stdlib>
using namespace metal;
constant uint n = 7u;
struct S { uint a; };
template <typename T> uint given(T a, uint b = n);
template <typename T> uint given(T n, uint b) { return b; }
template <typename T> uint uncalled(T a, uint b = n);
template <typename T> uint uncalled(T a, uint b) { return b; }
template <typename T = S> uint sized();
template <typename T> uint sized() { return uint(sizeof(T)); }
template <typename T> uint beside(T a, uint b = n);
template <typename T> uint beside(T a, uint b) { return b; }
uint beside(float2 a) { return 8u; }
kernel void template_redecl_default_refused_unused_valid(device uint *o [[buffer(0)]]) {
	o[0] = given(1u, 1001u);
	o[1] = given(2u, 1002u);
	o[2] = sized<ushort>();
	o[3] = beside(float2(1.0f));
	o[4] = uint(sizeof(S));
}
