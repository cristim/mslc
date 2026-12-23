// EXPECT: valid
// DISASM: OpConstant %uint 1001
// DISASM: OpConstant %uint 2001
// Refs #580: with an explicit argument the template that spells const is still the more specialised for a const
// object, and a non-const one still takes "thread T &". clang++ -std=c++17 stores 1001 2001.
#include <metal_stdlib>
using namespace metal;
template <typename R, typename T> uint f(const thread T &, R) { return 1001u; }
template <typename R, typename T> uint f(thread T &, R) { return 2001u; }
kernel void template_reference_const_explicit_argument_valid(device uint *o [[buffer(0)]]) {
	const uint y = 2u;
	uint x = 1u;
	o[0] = f<uint>(y, 1u);
	o[1] = f<uint>(x, 1u);
}
