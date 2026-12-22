// EXPECT: error names "h" is not lowered
// Refs #579: h(1u) means h(float) where the default is written (clang++: 4), and h(uint) below it.
#include <metal_stdlib>
using namespace metal;
uint h(float) { return 4u; }
template <typename T> uint f(T a, uint b = h(1u));
template <typename T> uint f(T a, uint b);
uint h(uint) { return 5u; }
template <typename T> uint f(T a, uint b) { return b; }
kernel void template_redecl_default_later_overload_rejected(device uint *o [[buffer(0)]]) {
	o[0] = f(1u);
}
