// EXPECT: error "[[" starts an attribute ([dcl.attr.grammar]/7)
// C++17 [dcl.attr.grammar]/7.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]]) { o[[]] [0] = 1; }
