// EXPECT: error names "n" is not lowered
// Refs #579: n is the outer constant where the default is written (clang++: 7), not N::n.
#include <metal_stdlib>
using namespace metal;
constant uint n = 7u;
namespace N {
template <typename T> uint f(T a, uint b = n);
constant uint n = 9u;
template <typename T> uint f(T a, uint b) { return b; }
}
kernel void template_redecl_default_namespace_constant_rejected(device uint *o [[buffer(0)]]) {
	o[0] = N::f(1u);
}
