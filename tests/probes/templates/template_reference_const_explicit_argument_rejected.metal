// EXPECT: error is ambiguous
// Refs #580 (C++17 [temp.deduct.partial]): templates are ordered as written, so an explicit R does not turn the
// deduced parameter into a uint that orders them (clang++: ambiguous).
#include <metal_stdlib>
using namespace metal;
template <typename R, typename T> uint f(const thread T &, R) { return 1u; }
template <typename R, typename T> uint f(thread T &, uint) { return 2u; }
kernel void template_reference_const_explicit_argument_rejected(device uint *o [[buffer(0)]]) {
	const uint y = 2u;
	o[0] = f<uint>(y, 1u);
}
