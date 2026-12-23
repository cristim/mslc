// EXPECT: error "[[" starts an attribute ([dcl.attr.grammar]/7)
// C++17 [dcl.attr.grammar]/7: two [ open an attribute only.
#include <metal_stdlib>
using namespace metal;

kernel void k(device uint *o [[buffer(0)]]) {
	o[[maybe_unused]] = 1;
}
