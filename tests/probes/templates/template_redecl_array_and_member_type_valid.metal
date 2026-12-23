// EXPECT: valid
// DISASM: OpConstant %uint 1001
// DISASM: OpConstant %uint 2001
// DISASM: OpConstant %uint 3001
// DISASM: OpConstant %uint 4001
// Refs #579: arrays that differ in const, and member types of two names, stay two templates.
// clang++ -std=c++17 stores 1001 2001 3001 4001.
#include <metal_stdlib>
using namespace metal;
struct A { typedef uint T; typedef float U; };
template <typename T> uint array(thread T [4]);
template <typename T> uint array(const thread T [4]);
template <typename U> uint array(thread U a[4]) { return 1001u; }
template <typename U> uint array(const thread U a[4]) { return 2001u; }
template <typename T> uint member(T, A::T);
template <typename U> uint member(U, A::U);
template <typename V> uint member(V a, A::T b) { return 3001u; }
template <typename V> uint member(V a, A::U b) { return 4001u; }
kernel void template_redecl_array_and_member_type_valid(device uint *o [[buffer(0)]]) {
	uint a[4] = {1u, 2u, 3u, 4u};
	const uint b[4] = {1u, 2u, 3u, 4u};
	o[0] = array(a);
	o[1] = array(b);
	o[2] = member<uint>(1u, 2u);
	o[3] = member<uint>(1u, 2.0f);
}
