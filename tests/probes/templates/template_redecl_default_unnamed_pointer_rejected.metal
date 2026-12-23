// EXPECT: error type of an unnamed parameter
// Refs #579: the refusal of a pointer default says which parameter when it has no name.
#include <metal_stdlib>
using namespace metal;
uint g(uint a, device uint * = nullptr) { return a; }
kernel void template_redecl_default_unnamed_pointer_rejected(device uint *o [[buffer(0)]]) {
	o[0] = g(1u);
}
