// EXPECT: error given on another declaration and names "float3" is not lowered
// Refs #579: the definition's template parameter float3 would hide the type the default names (clang++: 16).
#include <metal_stdlib>
using namespace metal;
template <typename T, typename V> uint f(T a, V v, uint b = sizeof(float3));
template <typename T, typename float3> uint f(T a, float3 v, uint b) { return b; }
kernel void template_redecl_default_type_named_parameter_rejected(device uint *o [[buffer(0)]]) {
	o[0] = f(1u, 2u);
}
