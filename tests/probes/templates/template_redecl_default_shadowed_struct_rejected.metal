// EXPECT: error given on another declaration and names "float4" is not lowered
// Refs #579: float4 is the builtin where the default is written (clang++: 16), not the struct declared after it.
#include <metal_stdlib>
using namespace metal;
namespace N {
template <typename T> uint f(T a, uint b = sizeof(float4));
struct float4 { float v; };
template <typename T> uint f(T a, uint b) { return b; }
}
kernel void template_redecl_default_shadowed_struct_rejected(device uint *o [[buffer(0)]]) {
	o[0] = N::f(1u);
}
