// EXPECT: valid
// DISASM: OpConstant %uint 1001
// DISASM: OpConstant %uint 2001
// DISASM: OpConstant %uint 3001
// DISASM: OpConstant %uint 4001
// DISASM: OpConstant %uint 6001
// Refs #579: templates that differ in the order of their parameters, in the order the template parameters are
// named or in an enable_if condition stay two, each declared in another spelling than it is defined in.
// clang++ -std=c++17 stores 1001 2001 3001 4001 6001.
// Only the const overload is called: mslc takes a call that both could serve for ambiguous, as before.
#include <metal_stdlib>
using namespace metal;
template <typename T, typename U> uint swapped(T, U);
template <typename U, typename T> uint swapped(T, U);
template <typename A, typename B> uint swapped(A a, B b) { return 1001u; }
template <typename B, typename A> uint swapped(A a, B b) { return 2001u; }
template <typename T> enable_if_t<(sizeof(T) == 4), uint> sized(T);
template <typename T> enable_if_t<(sizeof(T) == 2), uint> sized(T);
template <typename U> enable_if_t<(sizeof(U) == 4), uint> sized(U u) { return 3001u; }
template <typename U> enable_if_t<(sizeof(U) == 2), uint> sized(U u) { return 4001u; }
template <typename T> uint constness(thread T &);
template <typename T> uint constness(const thread T &);
template <typename U> uint constness(thread U &u) { return 5001u; }
template <typename U> uint constness(const thread U &u) { return 6001u; }
kernel void template_redecl_distinct_valid(device uint *o [[buffer(0)]]) {
	const uint c = 1u;
	o[0] = swapped<uint, float>(1u, 2.0f);
	o[1] = swapped<float, uint>(1u, 2.0f);
	o[2] = sized(1u);
	o[3] = sized(ushort(1));
	o[4] = constness(c);
}
