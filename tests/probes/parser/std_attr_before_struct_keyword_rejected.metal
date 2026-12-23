// EXPECT: error a struct or an enum takes it after its keyword
// C++17 [dcl.dcl]: ill-formed without a declarator.
#include <metal_stdlib>
using namespace metal;

[[maybe_unused]] struct A { uint a; };
kernel void k(device uint *o [[buffer(0)]]) {
	o[0] = 1;
}
