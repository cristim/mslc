// EXPECT: error given on another declaration and names "half2" is not lowered
// Refs #579: a constant may be called half2, and the inner one is not the one the default names (clang++: 7).
#include <metal_stdlib>
using namespace metal;
constant uint half2 = 7u;
namespace N {
template <typename T> uint f(T a, uint b = half2);
constant uint half2 = 9u;
template <typename T> uint f(T a, uint b) { return b; }
}
kernel void template_redecl_default_type_named_constant_rejected(device uint *o [[buffer(0)]]) {
	o[0] = N::f(1u);
}
