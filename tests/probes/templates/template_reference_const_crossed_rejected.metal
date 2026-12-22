// EXPECT: error is ambiguous
// Refs #580: each template is more specialised in one parameter, so neither wins (clang++: ambiguous).
#include <metal_stdlib>
using namespace metal;
template <typename T, typename U> uint f(thread T &, const thread U &) { return 1u; }
template <typename T, typename U> uint f(const thread T &, thread U &) { return 2u; }
kernel void template_reference_const_crossed_rejected(device uint *o [[buffer(0)]]) {
	const uint y = 2u;
	o[0] = f(y, y);
}
