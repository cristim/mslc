// EXPECT: error redefinition of the function template
// Refs #579: two bodies are a redefinition under different names too (clang++: "redefinition of 'f'").
#include <metal_stdlib>
using namespace metal;
template <typename T> uint f(T a, uint b) { return uint(a) + b; }
template <class U> uint f(const U x, uint) { return uint(x); }
kernel void template_redecl_redefinition_rejected(device uint *o [[buffer(0)]]) {
	o[0] = f(1u, 2u);
}
