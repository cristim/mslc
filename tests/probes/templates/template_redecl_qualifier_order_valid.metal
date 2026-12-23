// EXPECT: valid
// DISASM: OpConstant %uint 1001
// DISASM: OpConstant %uint 2001
// Refs #579: the qualifiers of the type a pointer or a reference leads to are one type in either order.
// clang++ -std=c++17 stores 1006 2002 for o[0] = 5 on entry.
#include <metal_stdlib>
using namespace metal;
template <typename T> uint buffer(device const T *);
template <typename T> uint buffer(const device T *p) { return uint(p[0]) + 1001u; }
template <typename T> uint reference(thread T const &);
template <typename T> uint reference(const thread T &r) { return uint(r) + 2001u; }
kernel void template_redecl_qualifier_order_valid(device uint *o [[buffer(0)]]) {
	o[0] = buffer(o + 0);
	o[1] = reference(1u);
}
