// EXPECT: error names "S" is not lowered
// Refs #579: S is the outer struct where the default is written (clang++: 8), not N::S.
#include <metal_stdlib>
using namespace metal;
struct S { uint a; uint b; };
namespace N {
template <typename T = S> uint f();
struct S { uint a; };
template <typename T> uint f() { return uint(sizeof(T)); }
}
kernel void template_redecl_default_template_type_rejected(device uint *o [[buffer(0)]]) {
	o[0] = N::f();
}
