// EXPECT: error given on a declaration and not on the definition
// Refs #579: C++ calls the definition with the declaration's default (clang++: 3). mslc does not carry it over.
#include <metal_stdlib>
using namespace metal;
template <typename T> uint f(T a, uint b = 2u);
template <typename T> uint f(T a, uint b) { return uint(a) + b; }
kernel void template_redecl_default_lost_rejected(device uint *o [[buffer(0)]]) {
	o[0] = f(1u);
}
