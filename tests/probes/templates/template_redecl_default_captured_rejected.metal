// EXPECT: error which another of its declarations gives to a parameter
// Refs #579: the default names the constant n, which the definition's parameter n would hide (clang++: 7).
#include <metal_stdlib>
using namespace metal;
constant uint n = 7u;
template <typename T> uint f(T a, uint b = n);
template <typename T> uint f(T n, uint b) { return b; }
kernel void template_redecl_default_captured_rejected(device uint *o [[buffer(0)]]) {
	o[0] = f(1u);
}
