// EXPECT: error unsupported attribute "fallthrough" on a struct field
// C++17 [dcl.attr.fallthrough]/1.
#include <metal_stdlib>
using namespace metal;

struct A { uint a [[fallthrough]]; };
kernel void k(device uint *o [[buffer(0)]]) {
	o[0] = 1;
}
