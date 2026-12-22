// EXPECT: error given on a declaration and not on the definition
// Refs #579: the same for a template parameter's default, also when the declaration comes last (clang++: 4).
#include <metal_stdlib>
using namespace metal;
template <typename T> uint f() { return uint(sizeof(T)); }
template <typename U = uint> uint f();
kernel void template_redecl_template_default_lost_rejected(device uint *o [[buffer(0)]]) {
	o[0] = f<>();
}
