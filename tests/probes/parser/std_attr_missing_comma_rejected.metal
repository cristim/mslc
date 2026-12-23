// EXPECT: error expected , or ] after the attribute [[maybe_unused]]
// C++17 [dcl.attr.grammar]: attributes are separated by commas.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]]) { [[maybe_unused deprecated]] uint x = 1; o[0] = x; }
