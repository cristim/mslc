// EXPECT: error given on a declaration and not on the definition
// Refs #579: the default of the first of three declarations still counts (clang++ calls the definition with it).
#include <metal_stdlib>
using namespace metal;
template <typename T> uint f(T a, T b = T(2));
template <typename T> uint f(T, T);
template <typename T> uint f(T a, T b) { return uint(a + b); }
kernel void template_redecl_default_lost_chain_rejected(device uint *o [[buffer(0)]]) {
	o[0] = f(1u);
}
