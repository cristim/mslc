// EXPECT: error names "a" is not lowered
// Refs #579: the definition calls the first parameter n and the second a (clang++: 2, the size of the first).
#include <metal_stdlib>
using namespace metal;
template <typename T> uint f(T a, uint n, uint s = sizeof(a));
template <typename T> uint f(T n, uint a, uint s) { return s; }
kernel void template_redecl_default_sizeof_parameter_rejected(device uint *o [[buffer(0)]]) {
	o[0] = f(ushort(1), 2u);
}
