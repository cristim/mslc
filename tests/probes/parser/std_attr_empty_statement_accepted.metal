// EXPECT: valid
// C++17 [dcl.attr.grammar]: "[[]]" says nothing, also ahead of a statement.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]]) { [[]]; [[]] o[0] = 1; }
