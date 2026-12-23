// EXPECT: error unsupported attribute "frobnicate" on a struct field
// A standard attribute does not carry another one in.
#include <metal_stdlib>
using namespace metal;

struct A { uint a [[maybe_unused, frobnicate]]; };
kernel void k(device uint *o [[buffer(0)]]) {
	o[0] = 1;
}
