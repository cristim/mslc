// EXPECT: error is ambiguous
// Refs #580: by value and by const reference are not ordered (clang++: ambiguous).
#include <metal_stdlib>
using namespace metal;
template <typename T> uint f(T) { return 1u; }
template <typename T> uint f(const thread T &) { return 2u; }
kernel void template_value_and_const_reference_rejected(device uint *o [[buffer(0)]]) {
	const uint y = 2u;
	o[0] = f(y);
}
