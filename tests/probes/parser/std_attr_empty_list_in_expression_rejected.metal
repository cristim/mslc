// EXPECT: error unexpected [ "[" in an expression
// C++17 [dcl.attr.grammar]/7: no list stands on an expression, not even an empty one.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]]) { o[0] = [[]] 1; }
