// EXPECT: error is ambiguous
// Refs #580: the const T that the first parameter would give the other template is dropped from a reference, so it
// does not agree with the pointer's and neither template is more specialised (clang++: ambiguous).
#include <metal_stdlib>
using namespace metal;
template <typename T> uint f(thread T &, thread T *) { return 1u; }
template <typename T> uint f(const thread T &, const thread T *) { return 2u; }
kernel void template_reference_const_pointer_crossed_rejected(device uint *o [[buffer(0)]]) {
	const uint z = 1u;
	const uint y[2] = {1u, 2u};
	o[0] = f(z, y);
}
