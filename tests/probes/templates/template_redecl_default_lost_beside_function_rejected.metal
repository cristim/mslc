// EXPECT: error given on a declaration and not on the definition
// Refs #579: refused also beside a function that takes the call, since C++ might prefer the template. Here
// clang++ takes the function.
#include <metal_stdlib>
using namespace metal;
uint f(uint a) { return a; }
template <typename T> uint f(T a, T b = T(2));
template <typename T> uint f(T a, T b) { return uint(a + b); }
kernel void template_redecl_default_lost_beside_function_rejected(device uint *o [[buffer(0)]]) {
	o[0] = f(6u);
}
