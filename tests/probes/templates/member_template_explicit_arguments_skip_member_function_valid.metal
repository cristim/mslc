// EXPECT: valid
// DISASM-MATCH: OpConstant %uint 88($|[^0-9])
// DISASM-NOT: OpConstant %uint 77
// Refs cristim/mslc#548: [over.match.funcs]. Template arguments, also an empty list, name the member templates
// alone, so the member function beside them is never called.
#include <metal_stdlib>
using namespace metal;
struct S {
	uint v;
	uint pick(uint x) const { return 77u; }
	template <typename T> uint pick(T x) const { return 88u; }
	uint go(uint x) const { return pick<uint>(x) + pick<>(x); }
};
kernel void k(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]])
{ S s = { 1u }; o[0] = s.pick<uint>(i); o[1] = s.pick<>(i); o[2] = s.pick<float>(i); o[3] = s.go(i); }
